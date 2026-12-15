# Schwartz 五点球面能量相变

**English**　[Overview](SchwartzReview/Docs/Review.en.md) · [Theorem concordance](SchwartzReview/Docs/Concordance.en.md) · [Proposed errata](SchwartzReview/Docs/Errata.en.md) · [Numerical methods](SchwartzReview/Docs/Numerical-Certificates.en.md) · [Independent verification](SchwartzReview/Docs/Independent-Verification.en.md)

本项目用 Lean 形式化 Richard Evan Schwartz 对 Melnyk–Knop–Smith 五点能量相变猜想的证明。

**[论文校对版 · 2026 v4](SchwartzReview/README.md)**　[逐条命题对照](SchwartzReview/Docs/命题对照.md) · [勘误建议](SchwartzReview/Docs/勘误.md) · [数值方法与计算规模](SchwartzReview/Docs/数值改动.md)

校对版以 [Schwartz 论文 v4](https://arxiv.org/abs/2301.05090v4) 为准，按原文编号对照 67 条命题及 §10 的四项判据。[解析主线](SchwartzReview/Paper/FivePointEnergy/PaperV4/MainResults.lean) 将三项大型计算列为前提。[完整证明](SchwartzReview/Numerics/FivePointEnergy/PaperV4/RepositoryBridge.lean) 代入已核验的数值结论，得到定理 1.1、1.2、1.3 和较窄的相变区间。

**[云端从源码独立验证已通过](https://github.com/Phat-137/Schwartz-5PointEnergy/actions/runs/49533644513)**，全程 8 小时 38 分 17 秒。详见[实测记录](SchwartzReview/Docs/云端独立验证.md#云端实测)。此前的本地组装复用了摘要核对通过的数值编译产物。[验收记录](SchwartzReview/Docs/Verification.md) 列出了最终声明、传递公理和复用范围。

设 <i>P</i> 为单位球面上五个互异点的构型，<i>d</i><sub>ij</sub> 为第 <i>i</i> 点和第 <i>j</i> 点之间的欧氏弦长。对正指数 <i>s</i>，Riesz 能量为

**<i>E</i><sub>s</sub>(<i>P</i>) = ∑<sub>0 ≤ i &lt; j ≤ 4</sub> <i>d</i><sub>ij</sub><sup>−s</sup>**

## 论文主定理

校对版的最终声明为 `RepositoryBridge.mainTheorems`，较窄区间见 `RepositoryBridge.phaseTransitionNarrow`。[Lean 验收入口](SchwartzReview/Numerics/Verification/SchwartzV4Complete.lean)

设 <i>s</i><sub>+</sub> = 15 + 25/512。Schwartz 在 2026 v4 的定理 1.1 中证明存在临界指数 <i>s</i><sub>∗</sub>，满足 15 &lt; <i>s</i><sub>∗</sub> &lt; <i>s</i><sub>+</sub>。下列极小构型按球面等距和重标号计。

- **0 &lt; <i>s</i> &lt; <i>s</i><sub>∗</sub>**　唯一极小构型是三角双锥，由两极和赤道上的等边三角形组成。
- **<i>s</i> = <i>s</i><sub>∗</sub>**　三角双锥与一个正方形底棱锥恰为两类极小构型。
- **<i>s</i><sub>∗</sub> &lt; <i>s</i> &lt; <i>s</i><sub>+</sub>**　每个指数对应一个唯一的正方形底棱锥极小构型。

对 −2 &lt; <i>s</i> &lt; 0，定理 1.2 采用势函数 <i>R</i><sub>s</sub>(<i>d</i>) = −<i>d</i><sup>−s</sup>，证明三角双锥是唯一极小构型。 [Schwartz 2026 v4 §1.2](https://arxiv.org/html/2301.05090v4#S1.SS2)

## 独立验证

### 论文校对版

仓库根目录默认构建论文校对版。首次运行先获取 Mathlib 缓存，此后直接执行 `lake build`。

~~~sh
lake exe cache get
lake build
~~~

默认目标 `Review` 包含解析主线、各专项验收和勘误反例。它核对数值前提与后续推理的衔接，不重放大型数值证书。只检查解析总入口可用 `lake build +Verification.SchwartzV4`。

要从源码核验全部数值证书和主定理，请在同一目录执行 `lake build +Verification.SchwartzV4Complete`。在干净环境中，这一步计算量很大，请先阅读[资源与并行建议](SchwartzReview/README.md#独立检查)。

### 在自己的 GitHub fork 云端独立验证

[云端独立验证指南](SchwartzReview/Docs/云端独立验证.md) · [分组预览](SchwartzReview/Docs/分组预览.csv) · [工作流配置](.github/workflows/independent-source-verification.yml)

1. Fork 本仓库，在自己的 fork 打开 **Actions** 并启用工作流。已有 fork 请先同步主线。
2. 选择 **Independent verification from source → Run workflow**，选择 `main`。建议先用 `shards=192` 组，按账户可用并发数设置 `parallel`，默认上限为 20 台机器。
3. 点击 **Run workflow** 后，工作流从源码编译共享模块，再跨机器并行核验数值证书。每台机器串行编译重型分片。最后用本轮产物组装主定理，检查定理类型和传递公理。确认 **Assemble and audit the complete theorem** 成功。

**仅手动触发。** 推送、PR 和合并均不会启动大型数值重放。若只有汇总失败且归档仍可用，选择 **Re-run failed jobs** 即可复用本轮成功的分组。

### 完整独立验证实测

2026 年 12 月 16 日（北京时间），[提交 `a64c91f`](https://github.com/Phat-137/Schwartz-5PointEnergy/tree/a64c91ff4c62557972656df4e20f141b5b3ef8ff) 在 GitHub Actions 上完成从源码验证。Lean 和 Mathlib 均为 4.36.0。仅复用外部依赖缓存，全部 13229 个项目模块由本轮构建。**194 个作业首次运行全部通过。**

| 阶段 | 模块数 | 实际经过时间 | 进程峰值 RSS |
|---|---:|---:|---:|
| 解析证明及共享依赖 | 584 | 1 小时 1 分 28 秒 | 未采集 |
| 数值验证（192 组） | 12360 | 6 小时 23 分 43 秒 | 最高 9.45 GiB |
| [汇总及主定理验收](https://github.com/Phat-137/Schwartz-5PointEnergy/actions/runs/49533644513/job/152831628557) | 285 | 1 小时 12 分 58 秒 | 4.30 GiB |

本次使用 `ubuntu-24.04`，设置 `shards=192`、`parallel=256`，实际最多 **20 台 Runner** 同时运行，每台串行核验重型模块。全程含调度共 **8 小时 38 分 17 秒**。表中内存取自编译步骤的进程记录，整机还需为系统和其他进程预留空间。

三项数值输入、定理 1.1–1.3 的合取及较窄相变区间均通过类型和传递公理检查。详见[分组耗时、内存与复现方法](SchwartzReview/Docs/云端独立验证.md#云端实测)。

## 论文资料

[原论文、TeX 与配套程序索引](参考文献/文献索引.md) · [2026 v4 全文](参考文献/01_Schwartz_2026_Divide_and_Conquer.pdf)

## 论文沿革

- **1977 年｜数值观察。** T. W. Melnyk、O. Knop 和 W. R. Smith 研究球面点能量的数值极小构型，在五点情形观察到极小构型从三角双锥转为正方形底棱锥。 [原论文书目](https://doi.org/10.1139/v77-246) · [Schwartz 对问题的回顾](https://arxiv.org/html/2301.05090v4#S1.SS1)
- **2010 年预印本、2013 年发表｜五电子问题。** Schwartz 先证明库仑势下五点的唯一极小构型是三角双锥。这对应正指数 <i>s</i> = 1。 [五电子论文](https://arxiv.org/abs/1001.3702v5) · [作者的发表记录](https://www.math.brown.edu/reschwar/energy_suite.html)
- **2016 年｜相变的原始完整证明。** Schwartz 发布 *The Phase Transition in 5 Point Energy Minimization*，以计算机辅助证明给出三角双锥唯一极小的指数范围，并确定临界相变。首版于 10 月 11 日上传，11 月 21 日发布 v3。 [2016 年原稿及版本记录](https://arxiv.org/abs/1610.03303v3)
- **2019–2020 年｜概要稿及期刊论文。** Schwartz 写成 *Five Point Energy Minimization: A Summary*，讲解长稿的主要思路并证明若干关键引理。期刊版题为 *Five Point Energy Minimization: A Synopsis*，2020 年发表于 *Constructive Approximation*。 [2019 年作者稿](https://www.math.brown.edu/reschwar/Papers/TBPsummary.pdf) · [2020 年期刊版](https://link.springer.com/article/10.1007/s00365-020-09500-7)
- **2023 年｜面向分工核对的重写。** Schwartz 以 *Divide and Conquer: A Distributed Approach to Five Point Energy Minimization* 为题重写长稿。2023 年 1 月的 arXiv 初版篇幅约为原稿的一半，并将证明组织为十个可分别核对的部分。 [2023 年初版](https://arxiv.org/abs/2301.05090v1)
- **2024 年｜按审阅任务编成七篇。** Schwartz 在作者网页回顾，完整稿曾多次尝试发表而未果。虽然重写稿已经给出证明的依赖图，各部分共用的背景材料和每位审阅者应阅读的范围仍需明确。他把相关背景补入对应分册，使审阅者能够逐篇核对。Paper 0 负责汇合其余六篇的结果。 [作者对审阅困难和拆分缘由的说明](https://www.math.brown.edu/reschwar/energy_suite.html)
- **2025 年 v3、2026 年 v4｜合订稿的后续修订。** v3 于 2025 年 1 月 15 日发布，将完整证明整理为七个可分别核对的部分。2026 年 9 月 28 日发布的 v4 根据审稿意见修订，并补充局部估计的细节、统一记号、复核计算程序。 [2025 年 v3](https://arxiv.org/abs/2301.05090v3) · [2026 年 v4 版本记录](https://arxiv.org/abs/2301.05090v4) · [作者的修订说明](https://arxiv.org/html/2301.05090v4#S1.SS4)

## 众包项目归档

原众包已结束。[众包最终版](https://github.com/Phat-137/Schwartz-5PointEnergy/tree/crowdsourcing-final) 保存原 Lean 工程、形式化指南、任务卡、认领规则、数值实验和验收工作流。[历史进度与贡献人员](https://phat-137.github.io/Schwartz-5PointEnergy/) 保留当时的验收和署名记录。

## 项目归属

本项目是[超理论坛](https://chaoli.club/) **Lean Learning Meow 大语言模型众包形式化企划**的一部分。

<p>
  <img src="docs/assets/lean-learning-meow.png" alt="Lean Learning Meow" width="165">
  <a href="https://chaoli.club/"><img src="docs/assets/chaoli.png" alt="超理论坛" width="235"></a>
</p>
