# G6 数值证书的候选搜索与精确复核

对旧证书树按子树所含终叶数从大到小搜索。线性规划用能量的有理切线、点对等式、乘积包络、径向支撑和矩约束给出候选对偶见证。每个见证用 `Fraction` 重建行、区间和余量，验明所有乘子为正以及所得下界严格超过三角双锥的能量。后续搜索沿原有分区处理仍开放的子树。外部程序负责选择参数和复核候选。关闭子树的正式证明在对应 Lean 数值模块中验收，沿用验收命题与归档接口。

## 从固定提交复现

使用包含结构化 `Replay*.lean`、`Base.lean` 和同名批次清单的干净 Git checkout。可以从当前工具所在的 checkout 调用脚本，把历史 checkout 传给 `--repo`。例如原版锐十次势 `1133020` 的结构化证书在提交 `9b12ce7a8cbf0a1bfaa0633c916b5f3afaf7855a`。搜索记录 Git 提交、统一换行后的 Replay 文件、基盒与清单摘要、求解器版本、见证标签和精确余量。独立复核固定同一提交，重建闭盒并检查子树之间无重叠。

搜索使用 Python 3.10+、NumPy 与 SciPy/HiGHS。复核只使用 Python 标准库及固定 checkout 内的箱体与有理行生成器。以下命令从含本目录的工程根目录运行。例中先在当前 checkout 储存试验输出，历史复现时把各条命令的 `--repo .` 换成固定 checkout 的路径。

```sh
python -m pip install numpy scipy
mkdir -p g6-search
python -B scripts/g6/optimization/search_compact.py --repo . --roots g10Sharp:1133020 --topdown 500 --lp-only --dense-ablation --topdown-mode denseMoments --out g6-search/first.jsonl
python -B scripts/g6/optimization/audit_global_hot_search.py --repo . --input g6-search/first.jsonl --mode denseMoments
python -B scripts/g6/optimization/residual_parallel_search.py --repo . --source g6-search/first.jsonl --roots g10Sharp:1133020 --budget 16 --extra-directions --out g6-search/residual.jsonl
python -B scripts/g6/optimization/residual_parallel_search.py --repo . --source g6-search/first.jsonl --roots g10Sharp:1133020 --out g6-search/residual.jsonl --verify --frontier-out g6-search/frontier.json
python -B -m unittest discover -s scripts/g6/optimization
```

更换同一路径的待审证书时，把候选提交保存为本地 Git 对象，搜索使用 `--source-head <40位提交ID> --source-dir <该提交的Batches目录>`，复核与续算使用相同的 `--source-dir`。程序逐文件核对归档内容与源提交，计算基盒时读取 Lean 中原有的有理截断值。采用其他约束族时用 `--topdown-mode` 选择，并用对应选项启用，例如 `--pair-squares --topdown-mode denseTangents`。

## 稀疏对偶见证的 C++ 筛选

`prune_dual.cpp` 先尝试去除贡献较小的约束行，再用 `prune_dual.py` 对每个候选复算精确余量。输入为 JSON 对象，含 `target` 和 `fixtures`。每项见证包含 `root`、`address`、`oldLeaves`、`bounds`、`margin`、`witness`。每个对偶行包含 `multiplier`、`rhs` 和 `entries`，其中 `entries` 的元素为 `[变量编号, 系数]`。有理数用整数字符串或分数字符串保存。零乘子对照与原见证一起筛选。全部删行建议用原始精确有理数重新核验，保留通过的参数供 Lean 写入和审定。

搜索只登记一种势时，上一节精确复核命令可追加 `--fixture-out g6-search/fixture.json` 来生成此输入。存在正余量见证时运行下列筛选。

```sh
mkdir -p g6-search/cpp
c++ -O3 -std=c++17 scripts/g6/optimization/prune_dual.cpp -o g6-search/cpp/prune_dual
python -B scripts/g6/optimization/prune_dual.py export --work g6-search/cpp --fixture g6-search/fixture.json
g6-search/cpp/prune_dual 1 --prune < g6-search/cpp/cpp_parallel_dual_input.tsv > g6-search/cpp/selected.txt
python -B scripts/g6/optimization/prune_dual.py verify --work g6-search/cpp --selection g6-search/cpp/selected.txt
```
