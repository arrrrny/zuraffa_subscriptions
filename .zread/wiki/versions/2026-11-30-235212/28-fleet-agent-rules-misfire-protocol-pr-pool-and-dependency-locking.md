This page documents the **fleet-level operating contract** that governs how any agent working inside `zuraffa_subscriptions` must behave when things break, when a pull request is opened, and when work must wait on other work. These are not stylistic preferences — they are hard, non-negotiable rules enforced by an external orchestration layer called the **forklift pool**, and they take precedence over every other instruction in the repository. Understanding them is prerequisite to contributing safely: violating the misfire protocol corrupts the audit trail, hand-merging a PR silently drops review findings, and busy-waiting on a locked task fights a structural guard that cannot be overridden. The rules live in a single `AGENTS.md` at the repo root, delimited by machine-readable HTML comment markers so tooling can extract each block deterministically.

## The Fleet Pointer: One Source of Truth Above This Repo
Before any rule in this repository applies, the agent must load `~/.agents/AGENTS.md` — the fleet-level rules file synced three times daily from `arrrrny/skills` (the single source of truth) by `sync-skills` inside `kimi-code-update`. This outer file owns the fleet-wide **HARD RULES**: the skills-sync obligation on every merge-PR task, the English-only response rule, the canonical GitHub account spelling (`arrrrny` = a + exactly 4 r's + ny), and the machine bootstrap contract. The precedence rule is explicit and asymmetric: *where this file and the fleet file disagree, the fleet file wins unless this file is MORE restrictive for this repo.* Future fleet-wide changes are made **once** in that outer file, never by editing every repo — which is why the local `AGENTS.md` opens with a `fleet-agents-pointer` block rather than restating fleet law.

Sources: [AGENTS.md](AGENTS.md#L1-L16)

## The Misfire Protocol: Stop, Report, Work Around, Annotate
A **misfire** is any test failure, compilation error, runtime crash, or unexpected output. The protocol is a fixed four-step sequence and it is marked as the hardcoded top rule, taking precedence over all others. The critical behavioral shift is that the agent **does not silently patch and proceed** — it stops on the *first* misfire, files a report upstream, and only then continues with a documented workaround. This preserves a truthful signal: the failure is captured at its source rather than rationalized away inside a consumer.

The protocol branches on *what* misfired, and the only difference is the report destination — the sequence and the "never rationalize it away" clause are identical for both.

| Aspect | Misfire related to `zuraffa` | Misfire related to the repo itself |
| --- | --- | --- |
| Step 1 | STOP IMMEDIATELY on first misfire | STOP IMMEDIATELY on first misfire |
| Step 2 | Report to `arrrrny/zuraffa` (command, expected vs actual, root cause) | Report to the repo's GitHub with full details |
| Step 3 | Continue with a workaround (skip test, alternative approach, or mock) | Continue with a workaround |
| Step 4 | Comment in code explaining the workaround + link the issue | Comment in code explaining the workaround |
| Precedence | Absolute — never skip or rationalize a misfire | Absolute — never skip or rationalize a misfire |

Sources: [AGENTS.md](AGENTS.md#L19-L37)

The following diagram traces the decision path an agent must follow the instant a command produces unexpected output. Note that reporting is **mandatory and non-optional** — the workaround is only permitted *after* the report exists, so the upstream issue is always the anchor the code comment points back to.

```mermaid
flowchart TD
    A[Command produces unexpected output] --> B{misfire?}
    B -- no --> Z[continue task]
    B -- yes --> C[STOP IMMEDIATELY]
    C --> D{related to zuraffa?}
    D -- yes --> E[Report to arrrrny/zuraffa]
    D -- no --> F[Report to repo GitHub]
    E --> G[Continue with workaround]
    F --> G
    G --> H[Add code comment + link issue]
    H --> Z
```

## The PR Pool: The Forklift Pipeline Owns Every Merge
Every pull request in these repos is reviewed by the **forklift pool** (`arrrrny/forklift`, the local PR-review pipeline). It mints exactly **three tasks in a fixed order**, and that chain is the *only* sanctioned path from "PR opened" to "PR merged." The agent's cardinal sin here is hand-merging: a manual merge lands the code while review findings are still open, which triggers the pool's **closed-PR guard** — the fixes task is killed (`…#<n> is closed — cancelled, no agent started`) and every finding the review posted is dropped with nobody to own it. That is described not as a review but as "a race the pipeline cannot win."

| Order | Task title | Role | Merge gate |
| --- | --- | --- | --- |
| 1 | `PR review <repo>#<n>` | Automated review; posts actionable findings on the PR | — |
| 2 | `Apply review fixes <repo>#<n>` | One fixes round, pushed onto the PR branch | Refuses while reviewer findings are unaddressed |
| 3 | `Merge PR <repo>#<n>` | The merge itself | The PR is done only when this row reads `done` |

Sources: [AGENTS.md](AGENTS.md#L39-L81)

The decisive operational insight is that **the pool's board is the source of truth, not the PR page.** An agent determines state by polling the loopback board (IPv4-only `127.0.0.1`, never `localhost`) and reading the three task rows. Each row's `status` is one of `queued`, `running`, `done`, `failed`, `needsInput`, `cancelled`, or `paused`; a `failed` or `cancelled` fixes row means the PR was *not* reviewed-and-fixed, and the recovery is to read `errorMessage`, fix the cause, and let the pipeline requeue — relabelling a failed task via `POST /tasks/<id>/label` requeues it in the same call. The simplest correct agent behavior is to **wait**: poll until the `Merge PR` row is terminal.

```bash
# the pool's board — loopback, IPv4-only (never `localhost`)
curl -s http://127.0.0.1:8888/tasks \
  | jq -r '.[] | select(.title | test("PR review|Apply review fixes|Merge PR")) \
          | [.title, .status, .id] | @tsv'
```

Sources: [AGENTS.md](AGENTS.md#L61-L80)

```mermaid
stateDiagram-v2
    [*] --> PR_review: PR opened
    PR_review --> Apply_fixes: findings posted
    Apply_fixes --> Merge_PR: fixes pushed
    Merge_PR --> [*]: row = done
    Apply_fixes --> Failed: closed-PR guard / error
    Failed --> Apply_fixes: fix cause + relabel requeues
    note right of Merge_PR
        Hand merge here drops all
        open findings — forbidden
    end note
```

## Dependency Locking: Waiting Is a Status, Not a Retry Loop
The pool models inter-task waiting as a first-class **status** named `locked`, never as a busy-wait retry loop. A task whose declared dependencies have not yet departed their last stops sits in `locked`; it is **born locked** when the hold already exists at mint time, and otherwise the pool's **30-second dependency sweep** locks it and stores the hold reason (`dependency lock: …`) on the row. The lock is **structural**, not advisory: the claim CAS wins `queued` rows only, so no agent decision, no force-start marker, and no settings row can place a locked row on a lane. This is why the rule forbids both "just starting" a locked task and cancelling one that "looks stuck" — the row is doing exactly what it was told.

Only two transitions release a lock, and both are external to agent discretion:

| Release path | Mechanism | Effect |
| --- | --- | --- |
| Sweep release | 30s dependency sweep | `locked -> queued`, one cycle after the dependency departs its last stop |
| Operator override | `POST /tasks/<id>/dependencies` with an **empty list** | Clears the set and releases at once |

Sources: [AGENTS.md](AGENTS.md#L83-L103)

The correct way to create a wait is to **declare the dependency at issue time**, which closes the race window where an agent could claim work whose prerequisite has not landed. Three equivalent declaration mechanisms produce a born-locked task: an issue-body line `Depends on: owner/repo#123`, the ingest flag `./ingest.sh --depends-on "owner/repo#123, owner/other#9"`, or a `dependencies` field on `POST /tasks`. The discipline extends to filing: when you file an issue that unblocks another, you state it in the blocker's body *and* in the dependent's `Depends on:` line.

Sources: [AGENTS.md](AGENTS.md#L105-L115)

```mermaid
flowchart LR
    A[Mint task] --> B{dependency hold exists?}
    B -- yes --> L[born locked]
    B -- no --> Q[queued]
    Q --> C{30s sweep detects unmet dep}
    C -- yes --> L
    L --> D{dependency departs last stop}
    D -- sweep +1 cycle --> Q
    D -- operator empty list --> Q
    Q --> R[claim CAS wins queued]
```

## Fix It Once, at the Package Level
Dependency locking is the orchestration mechanism behind a deeper architectural rule: **we own this ecosystem, so a defect in a shared package is fixed in the package, once — not patched around in each consumer.** If `zuraffa_*` needs a capability, the capability lands in the framework package; if a bug reproduces in a base package, the fix belongs there and dependents simply consume the release. A fix that lands in only one app is explicitly classified as an *incomplete* fix that must be ported down to the package that owns the behaviour. The two rules interlock precisely: when a change spans repos, the consumer declares `Depends on:` so its task stays `locked` until the package's PR merges — the dependency rule *is* the orchestration for "solve it once, at the layer that owns it." In this monorepo the principle is visible in the fleet-wide `dependency_overrides: xml: 7.1.0` policy applied uniformly across the package and its example, rather than patched per-consumer.

Sources: [AGENTS.md](AGENTS.md#L117-L133) · [pubspec.yaml](packages/zuraffa_subscriptions/pubspec.yaml#L35-L38) · [pubspec.yaml](packages/zuraffa_subscriptions/example/pubspec.yaml#L24-L27)

## How the Pieces Interlock
The three rules form a single closed loop: the **misfire protocol** guarantees that any breakage is reported upstream before it is worked around; the **PR pool** guarantees that reported work is reviewed, fixed, and merged only through its three-stage chain; and **dependency locking** guarantees that cross-repo work waits structurally until its prerequisite lands. An agent that internalizes all three never races the pipeline, never drops a review finding, and never fights a lock it cannot win.

```mermaid
flowchart TD
    M[Misfire detected] -->|report upstream first| R[Issue filed]
    R --> W[Work in /tmp clone + workaround]
    W --> PR[Open PR]
    PR --> P[Pool: review -> fixes -> merge]
    P --> D{depends on other repo?}
    D -- yes --> L[locked until dep merges]
    L --> P
    D -- no --> Done[Merge PR row = done]
```

## Where to Go Next
Having absorbed the fleet operating contract, continue with the release mechanics that these rules protect in [Release Workflow: Version Bump, Publish and Tag](27-release-workflow-version-bump-publish-and-tag), which details the `publish-<version>` branch dance and the dependency-bump chore obligation. For the tooling that files and labels the issues the misfire and dependency rules depend on, see [Spec Kit Extensions and the Dart TDD Profile](26-spec-kit-extensions-and-the-dart-tdd-profile). To understand the shared-package ownership principle in concrete code, read [Writing a Real StoreKit 2 or Play Billing Adapter as a Federated Sibling](18-writing-a-real-storekit-2-or-play-billing-adapter-as-a-federated-sibling).