# Independent verification of Schwartz’s five-point energy proof

[Overview](Review.en.md) · [Theorem concordance](Concordance.en.md) · [Numerical methods](Numerical-Certificates.en.md) · [Verification run](https://github.com/Phat-137/Schwartz-5PointEnergy/actions/runs/49533644513)

For the complete proof, use a GitHub fork or a fresh local checkout. To review only the deductions from Theorems 3.9, 3.12 and 3.15, use the shorter analytical build below.

## Time and memory

[Run 49533644513](https://github.com/Phat-137/Schwartz-5PointEnergy/actions/runs/49533644513) checked [revision a64c91f](https://github.com/Phat-137/Schwartz-5PointEnergy/tree/a64c91ff4c62557972656df4e20f141b5b3ef8ff) on 15 December 2026 from 11:52:17 to 20:30:34 UTC. **All 194 jobs succeeded on the first attempt.** The 13,229 project modules were built from source on standard public `ubuntu-24.04` runners. All five declarations passed.

| Stage | Modules | Elapsed (h:mm:ss) | Largest measured process RSS |
|---|---:|---:|---:|
| [Shared inputs](https://github.com/Phat-137/Schwartz-5PointEnergy/actions/runs/49533644513/job/152504164420) | 584 | 1:01:28 | Unmeasured |
| 192 numerical groups | 12,360 | 6:23:43 | 9.45 GiB |
| [Assembly and audit](https://github.com/Phat-137/Schwartz-5PointEnergy/actions/runs/49533644513/job/152831628557) | 285 | 1:12:58 | 4.30 GiB |
| **Total including scheduling gaps** | **13,229** | **8:38:17** | |

The run requested 256 concurrent jobs and reached **20 simultaneous runners**. The 192 groups consumed 119 h 37 min 52 s of runner time. The [slowest group](https://github.com/Phat-137/Schwartz-5PointEnergy/actions/runs/49533644513/job/152542472749) took 57 min 13 s. Total runner time was 121 h 52 min 18 s. The 193 archives occupied 2,151,469,506 bytes before extraction.

On comparable runners, divide the numerical runner time by the available concurrency and add 2 h 14 min 26 s for setup and assembly. Ten runners would take about 14 h 12 min plus scheduling delays and uneven group durations. The table reports the largest individual process measured by GNU time. Allow additional memory for other processes and the operating system. The median numerical group peaked at 4.92 GiB.

## Complete proof on a GitHub fork

1. [Fork the repository](https://github.com/Phat-137/Schwartz-5PointEnergy/fork) and enable **Actions** in the fork. Check your [Linux concurrency limit](https://docs.github.com/en/actions/reference/limits), storage and billing settings.
2. Open **Actions → Independent verification from source → Run workflow**. Select the branch to verify. For the exact published revision, first create the branch described below.
3. Set `shards` to **192** and `parallel` to the number of runners available, for example **20**. The first setting partitions the work. The second caps simultaneous jobs. GitHub queues excess work.
4. Choose **Run workflow** once. Confirm the commit on the run page. When **Assemble and audit the complete theorem** finishes, compare its output with the final checks below.

To reproduce the published revision, run these commands in a clone of **your fork** before step 2. Select `verify-a64c91f` in the branch menu.

~~~bash
git fetch origin
git branch verify-a64c91f a64c91ff4c62557972656df4e20f141b5b3ef8ff
git push origin verify-a64c91f
~~~

The [manual workflow](../../.github/workflows/independent-source-verification.yml) builds 338 paper modules and 246 shared dependencies once. The [scheduler](../../scripts/verify_from_source_ci.py) keeps dependent files together. It assigns the largest sets of files first, by source size, to the groups with the least work assigned so far. Each job compiles one numerical module at a time with `lean -j 1` and uploads its results. Assembly checks the planned module paths, imports the compiled results from this run and builds the coverage proofs and final theorems.

To inspect the assignment without starting Lean, run the following from the repository root with Python 3.12.

~~~bash
python3 scripts/verify_from_source_ci.py plan --shards 192 --output ../check-plan
~~~

**If a job fails**, inspect its first error. Each job has a 340-minute timeout. For a transient failure while the archives remain available, choose **Re-run failed jobs** on the same run. A failed group starts over. If only assembly failed, it can reuse all successful groups. A new dispatch starts from scratch.

## Complete proof on one machine

~~~bash
git clone https://github.com/Phat-137/Schwartz-5PointEnergy.git
cd Schwartz-5PointEnergy
git checkout --detach a64c91ff4c62557972656df4e20f141b5b3ef8ff
lake env lean --version
lake exe cache get
export LEAN_NUM_THREADS=1
lake build +Verification.SchwartzV4Complete
~~~

Omit the checkout line to test the current default branch. In PowerShell replace the `export` line with `$env:LEAN_NUM_THREADS = "1"`. The [toolchain](../../lean-toolchain) and [manifest](../../lake-manifest.json) pin Lean and Mathlib 4.36.0. The cache supplies external dependencies. Lake builds the project proofs locally. The thread setting limits each Lean process, but Lake may run several processes concurrently. The cloud measurements above give no upper bound on total local memory.

## Analytical proof only

In the same setup, replace the last build command with `lake build Review`. This default target checks the 338 modules in [Paper](../Paper), including the B43 coefficient calculations. For just the central deductions, use `lake build +Verification.SchwartzV4`. Both leave the [numerical comparisons](../Paper/FivePointEnergy/PaperV4/Calculation.lean) as hypotheses. Theorem 1.1 needs 3.9 and 3.12. Theorems 1.2 and 1.3 need 3.12 and 3.15.

## Final checks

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
