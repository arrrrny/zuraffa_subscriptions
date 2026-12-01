Releasing `zuraffa_subscriptions` is a **script-driven, three-phase pipeline** rather than a manual sequence of `pub` commands. A single declarative manifest (`PUBLISH.md`) names the three scripts that bracket a release — one to *prepare* a versioned branch, one to *publish* to pub.dev, and one to *merge, tag and clean up* — and the repository enforces a **mono-version policy** in which every package in the Zuraffa fleet ships under one shared version number. This page documents that pipeline end to end: the contract each script honors, the exact mutations each one performs on the working tree, and the invariants (clean tree, semver, propagation wait) that keep a release reproducible. It is the operational counterpart to the [Repo Layout](3-repo-layout-package-specs-scripts-and-agent-tooling) and the fleet-wide [Fleet Agent Rules](28-fleet-agent-rules-misfire-protocol-pr-pool-and-dependency-locking).

Sources: [PUBLISH.md](PUBLISH.md#L1-L39)

## The Release Contract at a Glance
The entire workflow is declared in one auto-generated manifest that a `publish-manager` skill produced and that is meant to be edited only when the workflow itself changes. It fixes the package manager as `pub.dev`, records that the repository currently ships a **single pure-Dart package** (`zuraffa_subscriptions`) with all packages public, and names the three scripts that must run in order. Because there are no federated platform adapters yet, the publish loop iterates over a one-element list; when StoreKit 2 / Play Billing siblings arrive they slot in as `packages/zuraffa_subscriptions_<platform>` and the same three scripts generalize over them.

| Phase | Script | Responsibility | Key side effect |
| --- | --- | --- | --- |
| Pre-publish | `scripts/prepare_for_publish.sh <version>` | Create `publish-<version>` branch, bump version, propagate CHANGELOG | One commit `Prepare for publishing version <version>` |
| Publish | `scripts/publish.sh` | Dry-run then force-publish, wait for pub.dev propagation | Package live on pub.dev |
| Post-publish | `scripts/push_to_master.sh -f` | Merge branch to `master`, tag, push, delete branch | Tag `<version>` on `master` |

Sources: [PUBLISH.md](PUBLISH.md#L5-L27)

## The End-to-End Flow
The pipeline is a strict left-to-right sequence: a human writes release notes, then each script hands off to the next with an explicit "Next:" hint printed at the end of the prepare step. The `-f` flag on the final script is what makes the merge non-interactive, which is why the documented one-liner uses it.

```mermaid
flowchart TD
    A["Write ## &lt;version&gt; entry at TOP<br/>of root CHANGELOG.md"] --> B["prepare_for_publish.sh &lt;version&gt;"]
    B --> B1["Validate semver X.Y.Z"]
    B1 --> B2["Require clean working tree"]
    B2 --> B3["Create branch publish-&lt;version&gt;"]
    B3 --> B4["Bump pubspec version +<br/>align in-family deps to ^version"]
    B4 --> B5["Propagate CHANGELOG entry<br/>into package CHANGELOG"]
    B5 --> B6["Commit: Prepare for publishing"]
    B6 --> C["git push origin publish-&lt;version&gt;"]
    C --> D["publish.sh"]
    D --> D1["Skip if version already on pub.dev"]
    D1 --> D2["dart pub publish --dry-run"]
    D2 --> D3["dart pub publish --force"]
    D3 --> D4["Poll pub.dev API up to 30×10s"]
    D4 --> E["push_to_master.sh -f"]
    E --> E1["Merge --no-ff into master"]
    E1 --> E2["git tag &lt;version&gt;"]
    E2 --> E3["push master --tags"]
    E3 --> E4["Delete publish branch<br/>locally + remotely"]
```

Sources: [PUBLISH.md](PUBLISH.md#L21-L27), [prepare_for_publish.sh](scripts/prepare_for_publish.sh#L63-L66)

## Phase 1 — Prepare: Branch, Bump and Propagate
`prepare_for_publish.sh` is the only phase that mutates source files, and it does so on a dedicated branch so `master` stays clean until the release is confirmed live. The version argument is optional: with no argument the script reads the current `version:` out of the package `pubspec.yaml`, and in all cases it rejects anything that is not strict `X.Y.Z` semver. It then refuses to run against a dirty tree (`git diff --quiet`) and creates `publish-<version>`, aborting if that branch already exists — a guard that makes a re-run non-destructive.

The **version bump** is a two-line `sed` per package: it rewrites `version:` to the new value and aligns any in-family `zuraffa_subscriptions: ^…` constraint to `^<version>`, so the package and its intra-family dependency ranges move together. The **CHANGELOG propagation** step is the subtle part: it uses `awk` to extract the `## <version>` block from the root `CHANGELOG.md` and splice it into each package CHANGELOG *below* the leading `# Changelog` title (collapsing any dangling blank line). If no matching root entry exists, it synthesizes a minimal entry from the last commit subject, so the script never fails for a missing note. Finally it stages everything and commits `Prepare for publishing version <version>`, printing `Next: bash scripts/publish.sh`.

Sources: [prepare_for_publish.sh](scripts/prepare_for_publish.sh#L7-L31), [prepare_for_publish.sh](scripts/prepare_for_publish.sh#L33-L66)

## Phase 2 — Publish: Dry-Run, Force, Wait
`publish.sh` is deliberately idempotent and network-aware. It iterates `PACKAGES_IN_ORDER` (currently just `zuraffa_subscriptions`), reads each package's version from its `pubspec.yaml`, and first queries the pub.dev JSON API — if that exact version string is already present, it prints "already on pub.dev — nothing to do" and skips, which makes a re-run after a partial failure safe. Otherwise it `cd`s into the package directory and runs `dart pub publish --dry-run` as a gate; any dry-run failure aborts the whole script before anything is uploaded. Only then does `dart pub publish --force` push the archive (the `--force` skips the interactive confirmation because the dry-run already validated the payload).

The closing loop is a **propagation wait**: it polls `https://pub.dev/api/packages/<pkg>` up to 30 times with a 10-second sleep, breaking as soon as the version appears. This turns "published" into an observable, verifiable state rather than a fire-and-forget command, which matters because the post-publish merge should only happen once the version is genuinely resolvable. The script requires `dart` on `PATH` and, per the manifest, needs no "restore dev" step because pub strips `dependency_overrides` at publish time.

Sources: [publish.sh](scripts/publish.sh#L8-L29), [PUBLISH.md](PUBLISH.md#L16-L19)

## Phase 3 — Merge, Tag and Clean Up
`push_to_master.sh` closes the loop by reconciling git history with the now-live package. It discovers the release branch by globbing `publish-*` (taking the first match) and derives `VERSION` by stripping the `publish-` prefix — so the branch name *is* the source of truth for the tag. Unless `-f` is passed it prompts for `[y/N]` confirmation; `-f` skips the prompt for automation. It guards against an empty merge with `git rev-list master..$BRANCH` and aborts if the branch has no commits beyond `master`.

The merge itself is a `git merge --no-ff` into `master` with a descriptive message, preserving the publish branch as a distinct merge node in history rather than fast-forwarding. It then creates a lightweight `git tag <version>` and pushes both the branch and tags with `git push origin master --tags`. When run with `-f` it additionally deletes the publish branch locally (`git branch -d`) and remotely (`git push origin --delete`, tolerating an already-gone remote), leaving no dangling release branch behind.

| Flag / condition | Behavior |
| --- | --- |
| no `-f` | Interactive `[y/N]` confirmation before merging |
| `-f` | Skip prompt, and delete the publish branch locally + remotely |
| branch has no new commits | Aborts with "nothing to merge" |
| no `publish-*` branch found | Aborts with an error |

Sources: [push_to_master.sh](scripts/push_to_master.sh#L6-L23)

## Versioning, the Mono Version Policy and Invariants
The repository follows a **mono-version policy**: every package in the Zuraffa fleet shares one version number, currently `7.6.1` as recorded identically in the package `pubspec.yaml`, the root `CHANGELOG.md`, and the package `CHANGELOG.md`. Fleet-wide bumps are driven out-of-band by `../zuraffa/scripts/update_fleet.sh <version>`, and the policy carries a hard coupling rule — whenever a version changes, the install guide in the repository `README.md` **must** be updated to that same release version in the same change. (Older `1.0.0` / `1.0.1` / `2.0.0` git tags predate the mono-version era and remain as historical anchors.)

Two invariants keep the pipeline safe regardless of package count. First, the behavioral contract (`specs/001-subscription-port`) and the mutation audit (`mutation-test.xml`) live at the repo root and are **never touched** by the publish pipeline — releasing cannot silently alter the quality evidence. Second, `dependency_overrides` (here `xml: 7.1.0`) require no conversion because pub ignores them at publish time, so the `zikzak`-style sibling path overrides never need rewriting before a release.

| Invariant | Where enforced | Effect |
| --- | --- | --- |
| Semver `X.Y.Z` only | `prepare_for_publish.sh` regex | Rejects non-conforming versions |
| Clean working tree | `git diff --quiet` | Refuses to release over uncommitted work |
| Idempotent publish | pub.dev API existence check | Re-run skips already-live versions |
| Observable success | 30×10s propagation poll | Merge only after version is resolvable |
| Contract untouched | Pipeline scope | Spec + mutation audit never modified |

Sources: [PUBLISH.md](PUBLISH.md#L29-L39), [pubspec.yaml](packages/zuraffa_subscriptions/pubspec.yaml#L6-L38), [CHANGELOG.md](CHANGELOG.md#L1-L3), [packages/zuraffa_subscriptions/CHANGELOG.md](packages/zuraffa_subscriptions/CHANGELOG.md#L1-L3)

## Running a Release: The Checklist
To cut a release, follow the five documented steps in order. The only manual authoring is the release note; everything else is scripted. Run the scripts from the repository root (the prepare script derives `ROOT_DIR` from `pwd`, and the publish script derives it from its own location).

1. Write the release notes as a `## <version>` entry at the **top** of the root `CHANGELOG.md`.
2. `./scripts/prepare_for_publish.sh <version>` — creates the branch, bumps, propagates, commits.
3. `git push origin publish-<version>` — publish the branch so the tag/merge has a remote.
4. `bash scripts/publish.sh` — dry-run, force-publish, wait for propagation.
5. `bash scripts/push_to_master.sh -f` — merge to `master`, tag `<version>`, push, delete the branch.

| Step | Command | Fails if… |
| --- | --- | --- |
| 2 | `./scripts/prepare_for_publish.sh <version>` | tree dirty, branch exists, version not semver |
| 4 | `bash scripts/publish.sh` | dry-run fails, `dart` not on PATH |
| 5 | `bash scripts/push_to_master.sh -f` | no `publish-*` branch, no commits beyond `master` |

Sources: [PUBLISH.md](PUBLISH.md#L21-L27), [prepare_for_publish.sh](scripts/prepare_for_publish.sh#L14-L22)

## Where to Go Next
Having shipped a version, the natural next readings are the fleet-level contribution rules that govern how agents and humans coordinate around these releases — see [Fleet Agent Rules: Misfire Protocol, PR Pool and Dependency Locking](28-fleet-agent-rules-misfire-protocol-pr-pool-and-dependency-locking). To understand *what* is being versioned and why the contract is frozen across releases, read [Reading the Behavioral Contract: Spec Structure and Requirement IDs](22-reading-the-behavioral-contract-spec-structure-and-requirement-ids) and [Mutation Testing and the Test Quality Audit](25-mutation-testing-and-the-test-quality-audit). For the mechanics of regenerating code that ships inside each release, see [Code Generation with build_runner and the Zorphy Builder](6-code-generation-with-build_runner-and-the-zorphy-builder).