# Schwartz 五点能量相变证明的 Lean 校对稿

本文核对 Richard Evan Schwartz 的 [Divide and Conquer: A Distributed Approach to Five Point Energy Minimization，v4](https://arxiv.org/abs/2301.05090v4)。从 [主定理](Paper/FivePointEnergy/PaperV4/MainResults.lean) 出发，可以分别审查相变、负指数及六种辅助势的极小构型。解析证明显式列出计算前提，完整证明再代入数值定理。

## 阅读顺序

| 想核对的问题 | 入口 |
| --- | --- |
| 论文的每个命题在 Lean 中怎样表述，证明有何差异？ | [正文 67 条命题及 §10 四项判据](Docs/命题对照.md) |
| 哪些区域能直接排除，哪些仍要计算？ | [大型计算的替代算法、覆盖和实测记录](Docs/数值改动.md) |
| 哪些原式或程序需要修正，依据是什么？ | [英文原句、修改建议和中文勘误说明](Docs/勘误.md) |
| 勘误的推导和历史依据在哪里？ | [勘误核验详录](Docs/勘误核验详录.md) |
| English review | [Overview](Docs/Review.en.md) · [Errata](Docs/Errata.en.md) · [Numerical certificates](Docs/Numerical-Certificates.en.md) |

## 证明结构

[Paper](Paper/) 包含论文校对主线。先看 [Calculation](Paper/FivePointEnergy/PaperV4/Calculation.lean) 中的三个命题，再看 [MainResults](Paper/FivePointEnergy/PaperV4/MainResults.lean) 怎样使用它们。

| 论文结果 | 使用的计算前提 | 提供前提的数值模块 |
| --- | --- | --- |
| 1.1 及相变点较窄下界 | 3.9 和 3.12 | [G4-9](Numerics/FivePointEnergy/Tasks/G4/Task_G4_9.lean) 与 [G6 五势](Numerics/FivePointEnergy/Tasks/G6/) |
| 1.3 六势结论 | 3.12 和 3.15 | G6 五势与 [三次势](Numerics/FivePointEnergy/Tasks/G6/Task_G6_N.lean) |
| 1.2 负指数 | 1.3 中的三次和五次势结论 | 经 1.3 传入，无额外大型计算 |

- [PaperV4](Paper/FivePointEnergy/PaperV4.lean) 汇集解析证明。其下的 [Errata](Paper/FivePointEnergy/PaperV4/Errata/) 独立存放勘误反例。修正后实际用到的正向证明留在相应章节，主定理无需导入反例。
- Paper 内的 Tasks、TaskStatements、Geometry 等目录提供证明实际调用的引理、定义与接口，沿用已有 Lean 名称。§§4–7 的有限系数核验随相应引理保留。尤其是 §6.12 的 [B43 分子](Paper/B43ConcreteNumerator.lean) 读取 [102,218 项整数表](Paper/FivePointEnergy/PaperV4/B43/phi.tsv)，再由 [判号证明](Paper/B43ConcreteSigns.lean) 接回 [B43 原论证](Paper/FivePointEnergy/PaperV4/B43Original.lean)。改动这份外部数据后须从干净构建复核相应模块。
- [Numerics](Numerics/) 保存三项大型计算所需的分片、检查器和覆盖证明。[RepositoryBridge](Numerics/FivePointEnergy/PaperV4/RepositoryBridge.lean) 把数值输出转为论文所需的精确命题，最后给出三条主定理的合取及较窄相变区间。旧版众包工程的总定理不参与这一步。

## 独立检查

推荐在仓库根目录运行 `lake exe cache get` 和 `lake build`，默认构建本校对版。以下命令也可在本目录独立运行。请在同一目录完成后续步骤，避免重复构建。工具链由 lean-toolchain 固定为 Lean 4.36.0，依赖由 lake-manifest.json 锁定。首次准备 Mathlib 后，可只选一个目标。Lake 根据 lakefile.toml 区分两个源码目录，同一入口下的两部分共用编译产物。请使用 Lake 构建，单独运行 lean --src-deps 在同名前缀下可能误报源文件位置。

~~~sh
lake exe cache get
lake build +Verification.SchwartzV4
~~~

[解析验收](Paper/Verification/SchwartzV4.lean) 检查编号声明、组合证明和反例的传递公理。它会编译解析证明所需的有限运算，包括 B43。默认的 lake build 还覆盖论文侧各专项验收，均不导入 Numerics。

完整目标会构建缺失的依赖。在干净目录执行下列命令会从头核验数值证书。只读解析证明时请停在上一步。

从源码独立重建时，先用单个 Lean 工作线程控制内存。PowerShell 使用下方命令，Bash 使用 `export LEAN_NUM_THREADS=1`。多个工作进程可各自占用大量内存，建议按根盒分配到独立机器，每台机器串行核验重型分片。先完成各势的证书和闭覆盖，再做最终组装。现有分片计时见[数值报告第 8 节](Docs/数值改动.md)，其中的归档恢复耗时不代表从头构建的耗时。

~~~powershell
$env:LEAN_NUM_THREADS = "1"
~~~

~~~sh
lake build +Verification.SchwartzV4Complete
~~~

[完整验收](Numerics/Verification/SchwartzV4Complete.lean) 核对三个输入、三条主定理的合取及较窄区间的类型和传递公理。允许的公理为 propext、Classical.choice、Quot.sound。

## 版本与验收范围

2026-12-13 本地整理。数值源码取自 [众包基线 36cab2c2](https://github.com/Phat-137/Schwartz-5PointEnergy/tree/36cab2c2bf4d80048254f0ce8220b9ab4d4fd63a) 所在工作树。球面几何依赖来自原项目所附的 [SphericalGeometry](https://github.com/Phat-137/Schwartz-5PointEnergy/blob/36cab2c2bf4d80048254f0ce8220b9ab4d4fd63a/Vendor/SOURCE.md)。

本地使用 Lean 4.36.0，复用原工作树的解析依赖，单独运行本稿的 14 个验收文件。解析总入口通过 297 次声明公理检查，13 项专项验收全部通过。随后复用摘要已核对的数值归档，完成定理 3.9、3.12 和 3.15 的接入。定理 1.1、1.2、1.3 和较窄的相变区间均通过无条件验收及传递公理检查。本次未重放大型数值证书。完整组装的记录见[本地验收说明](Docs/Verification.md)。
