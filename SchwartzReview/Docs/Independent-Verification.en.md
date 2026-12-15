# Independent verification of Schwartz’s five-point energy proof

[Overview](Review.en.md) · [Theorem concordance](Concordance.en.md) · [Numerical methods](Numerical-Certificates.en.md) · [Verification run](https://github.com/Phat-137/Schwartz-5PointEnergy/actions/runs/49533644513)

To check how the paper uses the three numerical comparisons, follow §1. To check the comparisons as well, choose either the local build in §2 or the distributed build in §3. Both routes use the same final Lean file. The distributed build took **8 h 38 min 17 s** with up to 20 simultaneous numerical jobs.

## 1. Check the analytical proof locally

Install Git and [Elan](https://github.com/leanprover/elan). These Bash commands select the exact revision used for the published run. Use a short checkout path on Windows and run Lake from the repository root.

~~~bash
git clone https://github.com/Phat-137/Schwartz-5PointEnergy.git
cd Schwartz-5PointEnergy
git checkout --detach a64c91ff4c62557972656df4e20f141b5b3ef8ff
lake env lean --version
lake exe cache get
lake build Review
~~~

The [toolchain](../../lean-toolchain) selects Lean 4.36.0. The [manifest](../../lake-manifest.json) pins Mathlib 4.36.0 and its dependencies. Retain the manifest. The cache command obtains compiled external dependencies. A fresh checkout contains no compiled project proofs.

`Review` is the default target. It builds the 338 modules under [Paper](../Paper), including checks of individual paper statements, counterexamples and finite calculations such as the B43 coefficient tests. For the central analytical audit alone, use `lake build +Verification.SchwartzV4` in place of the last line. Neither target imports the large proof trees under [Numerics](../Numerics).

The [analytical deductions](../Paper/FivePointEnergy/PaperV4/MainResults.lean) take explicit hypotheses. Theorem 1.1 uses 3.9 and 3.12. Theorems 1.2 and 1.3 use 3.12 and 3.15. A successful analytical build establishes these implications.

## 2. Verify the complete result on one machine

After the setup in §1, run the following from the same directory. The preceding analytical build is optional. Lake reuses modules just built there.

~~~bash
export LEAN_NUM_THREADS=1
lake build +Verification.SchwartzV4Complete
~~~

In PowerShell, use `$env:LEAN_NUM_THREADS = "1"` before the same Lake command. On a fresh checkout the target builds the required numerical proofs from source. Allow substantial time and disk space. The setting limits Lean worker threads. Multiple compiler processes can still consume memory at once. For explicit serial scheduling of heavy files on each machine, use §3.

After a successful build, `lake env lean -DautoImplicit=false SchwartzReview/Numerics/Verification/SchwartzV4Complete.lean` checks the final file again using the compiled dependencies.

## 3. Verify from source on a GitHub fork

1. [Fork the repository](https://github.com/Phat-137/Schwartz-5PointEnergy/fork). Open **Actions** in the fork and enable workflows. If the fork predates the workflow, sync its default branch first.
2. Select **Independent verification from source → Run workflow**. Choose the branch to check. The default branch tests its current head. To reproduce the exact published revision, first create a branch in your fork at [a64c91f](https://github.com/Phat-137/Schwartz-5PointEnergy/tree/a64c91ff4c62557972656df4e20f141b5b3ef8ff) and select that branch.
3. Set **shards** to **192**. Set **parallel** to your available Linux concurrency, for example **20**. The published run requested 256 and reached 20. A higher request cannot raise account limits. Check [GitHub’s limits](https://docs.github.com/en/actions/reference/limits), [runner specifications](https://docs.github.com/en/actions/reference/runners/github-hosted-runners) and your storage and billing settings first.
4. Click **Run workflow** once. Check the commit on the run page. After the groups finish, open **Assemble and audit the complete theorem** and check the messages in §4.

Alternatively, use an authenticated [GitHub CLI](https://cli.github.com/). Set `REPO` to your fork and `BRANCH` to the existing branch you want to verify. Run only one of the two launch procedures.

~~~bash
REPO="$(gh api user --jq .login)/Schwartz-5PointEnergy"
BRANCH=main
gh workflow run independent-source-verification.yml -R "$REPO" --ref "$BRANCH" -f shards=192 -f parallel=20
gh run list -R "$REPO" --workflow independent-source-verification.yml --limit 3
~~~

The [workflow](../../.github/workflows/independent-source-verification.yml) runs only on manual dispatch. The [Python driver](../../scripts/verify_from_source_ci.py) performs three stages.

| Stage | What the runners do |
|---|---|
| Shared inputs | Build the 338 paper modules and 246 shared dependencies. Upload these inputs and a plan containing the commit SHA. |
| Numerical groups | Each runner restores the shared inputs, compiles its assigned modules serially with `lean -j 1` and uploads one archive. Other groups can continue if one fails. |
| Assembly | Restore each archive in turn, checking the planned paths and presence of compiled modules. Compile the remaining 285 modules, including coverage proofs, the bridge and the final audit. |

To inspect the split without compiling anything, run `python3 scripts/verify_from_source_ci.py plan --shards 192 --output ../check-plan` with Python 3.12 or later. The driver checks that each module occurs once and all imports are available in order. It keeps dependent numerical files together and assigns larger components first to the lightest group, estimating work from source size. See the [group summary](分组预览.csv) or the plan.json file in the run’s source-proof-support archive.

**Recovery.** Inspect the first error in a failed job. For a transient failure with the archives still available, choose **Re-run failed jobs** in the same run. A group that failed before upload starts again as a unit. If only assembly failed, the successful groups remain available to it. A new manual dispatch starts a fresh verification. The workflow sets a 340-minute timeout per job.

## 4. Read the final checks

The [bridge](../Numerics/FivePointEnergy/PaperV4/RepositoryBridge.lean) applies the analytical proof to the numerical theorems. The [final audit](../Numerics/Verification/SchwartzV4Complete.lean) checks the following declarations in `RepositoryBridge` against their expected types and calls Lean’s `collectAxioms` on each.

| Declaration | Expected result |
|---|---|
| `theorem39` | Critical comparison II, Theorem 3.9 |
| `theorem312` | The five comparisons of Theorem 3.12 |
| `theorem315` | Cubic comparison on the extended exterior, Theorem 3.15 |
| `mainTheorems` | `Theorem11 ∧ Theorem12 ∧ Theorem13` |
| `phaseTransitionNarrow` | A transition strictly between $15+24/512$ and $15+25/512$ |

The audit permits only `propext`, `Classical.choice` and `Quot.sound` as transitive axioms. A proof using `sorry` would introduce `sorryAx` and fail this check. External searches suggest subdivisions and rational witnesses. Lean verifies coverage and the inequalities using those data. The distributed check relies on the pinned toolchain, external dependency cache and integrity of the runners and archives. Assembly imports the modules compiled in the same run.

Look for the first line below in the Lean output. The distributed driver adds the second line. Its SHA should match your run.

~~~text
Verified the axiom allowlist for the three numerical inputs and the two unconditional results.
Accepted the complete theorem from source at a64c91ff4c62557972656df4e20f141b5b3ef8ff
~~~

## 5. Measured results

[Run 49533644513](https://github.com/Phat-137/Schwartz-5PointEnergy/actions/runs/49533644513) checked [revision a64c91f](https://github.com/Phat-137/Schwartz-5PointEnergy/tree/a64c91ff4c62557972656df4e20f141b5b3ef8ff) on 15 December 2026 from 11:52:17 to 20:30:34 UTC. **All 194 jobs succeeded on the first attempt.** The 13,229 project modules were built from source on standard public `ubuntu-24.04` runners. All five declarations passed.

| Stage | Modules | Elapsed (h:mm:ss) | Largest measured process RSS |
|---|---:|---:|---:|
| [Shared inputs](https://github.com/Phat-137/Schwartz-5PointEnergy/actions/runs/49533644513/job/152504164420) | 584 | 1:01:28 | Unmeasured |
| 192 numerical groups | 12,360 | 6:23:43 | 9.45 GiB |
| [Assembly and audit](https://github.com/Phat-137/Schwartz-5PointEnergy/actions/runs/49533644513/job/152831628557) | 285 | 1:12:58 | 4.30 GiB |
| **Total including scheduling gaps** | **13,229** | **8:38:17** | |

The numerical stage ran from the first group’s start to the last group’s finish. Individual jobs averaged 37 min 23 s, with a median of 37 min 8.5 s. The [longest group](https://github.com/Phat-137/Schwartz-5PointEnergy/actions/runs/49533644513/job/152542472749) took 57 min 13 s. Total runner time was 121 h 52 min 18 s, including 119 h 37 min 52 s for numerical jobs. The 193 archives occupied 2,151,469,506 bytes in total. Unpacked modules, dependencies and tools require additional disk space.

GNU time reported a median peak resident set size of 4.92 GiB across numerical groups. [Group 043](https://github.com/Phat-137/Schwartz-5PointEnergy/actions/runs/49533644513/job/152542456419) reached 9,913,424 KiB. These are process measurements. Allow additional RAM for other processes and the operating system. The shared stage did not record RSS.

For a first estimate on comparable machines, divide the numerical runner time by the available concurrency, then add 2 h 14 min 26 s for shared compilation and assembly. At ten concurrent jobs this gives about 14 h 12 min before allowing for queueing and uneven group durations. The slowest group also sets a lower bound on the numerical stage.
