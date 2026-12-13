# 校对版验收记录

本地核验日期为 2026 年 12 月 13 日。Lean 4.36.0 和 Mathlib 锁文件与原工程一致。下列结果来自本稿的验收文件，复用了已有编译依赖，耗时仅计本次检查。独立从源码构建的命令见 [README](../README.md)。

## 解析部分

[总入口](../Paper/Verification/SchwartzV4.lean) 的 95 组公理检查涉及 297 次声明核对，同一声明可能在不同组出现。检查允许的传递公理为 propext、Classical.choice 和 Quot.sound。原文反例和补证随专项验收单独核对。

| Lean 验收文件 | 结果 | 本次耗时（秒） |
| --- | --- | ---: |
| [SchwartzV4](../Paper/Verification/SchwartzV4.lean) | 通过 | 256 |
| [B43Actual](../Paper/Verification/B43Actual.lean) | 通过 | 25 |
| [Paper45](../Paper/Verification/Paper45.lean) | 通过 | 17 |
| [Paper48](../Paper/Verification/Paper48.lean) | 通过 | 18 |
| [Paper5Exact](../Paper/Verification/Paper5Exact.lean) | 通过 | 18 |
| [Paper73](../Paper/Verification/Paper73.lean) | 通过 | 21 |
| [Paper82](../Paper/Verification/Paper82.lean) | 通过 | 19 |
| [Paper9](../Paper/Verification/Paper9.lean) | 通过 | 26 |
| [PaperGeometryEnergyAlignment](../Paper/Verification/PaperGeometryEnergyAlignment.lean) | 通过 | 23 |
| [PaperInterpolationAlignment](../Paper/Verification/PaperInterpolationAlignment.lean) | 通过 | 18 |
| [PaperMainAlignment](../Paper/Verification/PaperMainAlignment.lean) | 通过 | 28 |
| [PaperNumberedStatements](../Paper/Verification/PaperNumberedStatements.lean) | 通过 | 27 |
| [PaperReviewSupplements](../Paper/Verification/PaperReviewSupplements.lean) | 通过 | 26 |
| [PaperSymmetryCriticalAlignment](../Paper/Verification/PaperSymmetryCriticalAlignment.lean) | 通过 | 26 |

## 数值输入与完整组装

定理 3.9 的 G4-9 使用 GitHub 归档 16147469691。归档的 SHA-256 与原组装清单一致。复用其中 16 个模块，因整理版修改了解析引理的可见性和导数证明，重新编译 G4-4 与 G4-9 两个汇总模块。G4-9 的传递公理为 propext、Classical.choice、Quot.sound。

定理 3.12 和 3.15 使用已验收的 G6 归档。核对 351 份归档清单后，按本稿对应的源码选取 12,487 个模块，逐一核实源码及编译产物的 SHA-256。源码兼容 CRLF 与 LF 换行。12,487 个 `.olean` 和 24,974 个配套的 `.olean.private`、`.olean.server` 文件均匹配，没有缺项。此次直接导入这些模块，未重放大型数值分片。

本次组装清单共 386 项，包括 382 个 G6 支持和汇总模块、G4-6、§7.3 专项检查、仓库接入模块与最终验收入口。G4-6 原先跨文件引用了私有引理，现直接用区间端点不等式证明包含关系。独立核对了 `Task_G4_6.proof` 与 `Task_G4_6.closedProof`，最终清单 386 项全部通过。

[最终验收入口](../Numerics/Verification/SchwartzV4Complete.lean) 核对了以下五个声明的类型和传递公理。三项数值输入已有证明，最后两项均无待补前提。所有声明的传递公理均在本文所列的三项许可范围内。

```text
RepositoryBridge.theorem39 : Theorem39
RepositoryBridge.theorem312 : Theorem312
RepositoryBridge.theorem315 : Theorem315
RepositoryBridge.mainTheorems : Theorem11 ∧ Theorem12 ∧ Theorem13
RepositoryBridge.phaseTransitionNarrow : ∃ s ∈ Set.Ioo (15 + 24 / 512) sPlus, PhaseTransitionAt s
Verified the axiom allowlist for the three numerical inputs and the two unconditional results.
```
