window.PROJECT_PROGRESS = {
  "source": {
    "revision": "115d9f1307121ca9aa97c76866c366a1681321bb",
    "asOf": "2026-12-05T23:35:05+08:00",
    "activityAsOf": "2026-12-05T15:35:25+00:00",
    "contributorsAsOf": "2026-12-05T15:35:52+00:00",
    "repoUrl": "https://github.com/Phat-137/Schwartz-5PointEnergy"
  },
  "tasks": [
    {
      "id": "G0-1",
      "title": "构型、球极坐标与区域",
      "group": "G0",
      "status": "complete",
      "note": "已验收并合并",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G0-1.md",
      "dependencyIds": [],
      "dependencyNote": "Mathlib 与随工程提供的球面几何模块"
    },
    {
      "id": "G0-2",
      "title": "六势包含与归一化代表",
      "group": "G0",
      "status": "complete",
      "note": "已验收并合并 · #108",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G0-2.md",
      "dependencyIds": [
        "G0-1"
      ],
      "dependencyNote": "G0-1"
    },
    {
      "id": "G0-3",
      "title": "正指数极小值的存在",
      "group": "G0",
      "status": "complete",
      "note": "已验收并合并",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G0-3.md",
      "dependencyIds": [
        "G0-1"
      ],
      "dependencyNote": "G0-1"
    },
    {
      "id": "G0-4",
      "title": "正指数相变与闭右端点",
      "group": "G0",
      "status": "conditional",
      "note": "整项条件证明已合并，交付相变定理与闭右端点的组装 · #147",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G0-4.md",
      "dependencyIds": [
        "G0-1",
        "G0-2",
        "G0-3",
        "G1-4",
        "G1-10",
        "G2-5",
        "G3-5",
        "G4-2",
        "G4-6",
        "G4-9",
        "G6-5"
      ],
      "dependencyNote": "G0-1、G0-2、G0-3、G1-4、G1-10、G2-5、G3-5、G4-2、G4-6、G4-9、G6-5"
    },
    {
      "id": "G0-N",
      "title": "三次势的扩大区域包含",
      "group": "G0",
      "status": "complete",
      "note": "已验收并合并 · #112",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G0-N.md",
      "dependencyIds": [
        "G0-1",
        "G0-2"
      ],
      "dependencyNote": "G0-1、G0-2 的通用规范化"
    },
    {
      "id": "G0-N-A",
      "title": "负指数全局最优与辅助势汇总",
      "group": "G0",
      "status": "conditional",
      "note": "整项条件证明已合并 · #87",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G0-N-A.md",
      "dependencyIds": [
        "G0-N",
        "G2-N",
        "G6-N",
        "G1-N",
        "G0-4",
        "G1-10"
      ],
      "dependencyNote": "G0-N、G2-N、G6-N、G1-N、G0-4 的辅助势比较、G1-10"
    },
    {
      "id": "G0-P",
      "title": "高阶辅助势的显式竞争构型",
      "group": "G0",
      "status": "complete",
      "note": "已验收并合并",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G0-P.md",
      "dependencyIds": [
        "G0-1"
      ],
      "dependencyNote": "G0-1"
    },
    {
      "id": "G1-1",
      "title": "三套配准矩阵与四个 Rolle 根",
      "group": "G1",
      "status": "complete",
      "note": "已验收并合并",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G1-1.md",
      "dependencyIds": [
        "G0-1"
      ],
      "dependencyNote": "G0-1"
    },
    {
      "id": "G1-2",
      "title": "插值系数与 Case 1 端点正性",
      "group": "G1",
      "status": "complete",
      "note": "已验收并合并 · #131",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G1-2.md",
      "dependencyIds": [
        "G1-1",
        "C-2"
      ],
      "dependencyNote": "G1-1、C-2"
    },
    {
      "id": "G1-3",
      "title": "Case 1 根数与逐弦下界",
      "group": "G1",
      "status": "complete",
      "note": "已验收并合并 · #71",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G1-3.md",
      "dependencyIds": [
        "G1-1"
      ],
      "dependencyNote": "G1-1"
    },
    {
      "id": "G1-4",
      "title": "三个势对的 Riesz 能量插值",
      "group": "G1",
      "status": "conditional",
      "note": "整项条件证明已合并 · #117",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G1-4.md",
      "dependencyIds": [
        "G0-1",
        "G1-1",
        "G1-2",
        "G1-3",
        "G1-7",
        "G1-10"
      ],
      "dependencyNote": "G0-1、G1-1、G1-2、G1-3、G1-7、G1-10"
    },
    {
      "id": "G1-5",
      "title": "Tumanov 极小点与平衡方程",
      "group": "G1",
      "status": "complete",
      "note": "已验收并合并 · #106",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G1-5.md",
      "dependencyIds": [
        "G0-1"
      ],
      "dependencyNote": "G0-1"
    },
    {
      "id": "G1-6",
      "title": "Tumanov Case 0 的矩阵排除",
      "group": "G1",
      "status": "complete",
      "note": "已验收并合并 · #58",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G1-6.md",
      "dependencyIds": [
        "G1-5"
      ],
      "dependencyNote": "G1-5 的对角平衡方程"
    },
    {
      "id": "G1-7",
      "title": "Cases 2–3 根数与符号证书",
      "group": "G1",
      "status": "complete",
      "note": "已验收并合并 · #107",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G1-7.md",
      "dependencyIds": [
        "G1-1",
        "C-1",
        "C-2"
      ],
      "dependencyNote": "G1-1、C-1、C-2"
    },
    {
      "id": "G1-8",
      "title": "Tumanov Cases 1–3 的大圆反射归约",
      "group": "G1",
      "status": "complete",
      "note": "已验收并合并 · #127",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G1-8.md",
      "dependencyIds": [
        "G1-5"
      ],
      "dependencyNote": "G1-5 的对角平衡方程和非平面结论"
    },
    {
      "id": "G1-9",
      "title": "Tumanov 非对角消元",
      "group": "G1",
      "status": "complete",
      "note": "已验收并合并",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G1-9.md",
      "dependencyIds": [],
      "dependencyNote": "§6 的清分母驻点方程及实参数条件，均列作显式输入"
    },
    {
      "id": "G1-10",
      "title": "Tumanov 对角分支与唯一极小",
      "group": "G1",
      "status": "partial",
      "note": "实对角分类与组装已合并，待闭合 · #126",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G1-10.md",
      "dependencyIds": [
        "G0-1",
        "G1-5",
        "G1-6",
        "G1-8",
        "G1-9"
      ],
      "dependencyNote": "G0-1、G1-5、G1-6、G1-8、G1-9"
    },
    {
      "id": "G1-N",
      "title": "负指数逐弦插值",
      "group": "G1",
      "status": "conditional",
      "note": "整项条件证明已合并 · #134",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G1-N.md",
      "dependencyIds": [
        "G1-1",
        "C-2",
        "G1-10"
      ],
      "dependencyNote": "G1-1 的插值代数、C-2、G1-10 的严格取等。G₃,G₅ 严格比较可作为显式参数。",
      "sliceProgress": {
        "kind": "named",
        "done": 2,
        "total": 2,
        "label": "具名分片已验收"
      }
    },
    {
      "id": "G2-1",
      "title": "点对有理式、光滑性与中心驻点",
      "group": "G2",
      "status": "complete",
      "note": "已验收并合并 · #25",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G2-1.md",
      "dependencyIds": [
        "G0-1"
      ],
      "dependencyNote": "G0-1"
    },
    {
      "id": "G2-2",
      "title": "中心 Hessian 与正定余量",
      "group": "G2",
      "status": "complete",
      "note": "已验收并合并 · #168",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G2-2.md",
      "dependencyIds": [
        "G2-1"
      ],
      "dependencyNote": "G2-1"
    },
    {
      "id": "G2-3",
      "title": "中心三至六阶偏导界",
      "group": "G2",
      "status": "complete",
      "note": "已验收并合并 · #121",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G2-3.md",
      "dependencyIds": [
        "G2-1"
      ],
      "dependencyNote": "G2-1"
    },
    {
      "id": "G2-4",
      "title": "有理偏导递推与通用绝对值界",
      "group": "G2",
      "status": "complete",
      "note": "已验收并合并 · #23",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G2-4.md",
      "dependencyIds": [
        "G2-1"
      ],
      "dependencyNote": "G2-1 的有理式和光滑性"
    },
    {
      "id": "G2-5",
      "title": "Hessian 扰动与闭立方体严格比较",
      "group": "G2",
      "status": "conditional",
      "note": "整项条件证明已合并，已有 G2-2、G2-3 两项输入，余下 TumanovMinimum · #136",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G2-5.md",
      "dependencyIds": [
        "G2-1",
        "G2-2",
        "G2-3",
        "G2-6",
        "G0-1",
        "G1-10"
      ],
      "dependencyNote": "G2-1、G2-2、G2-3、G2-6、G0-1 的 G₁ 比较、G1-10 的 G₂ 比较"
    },
    {
      "id": "G2-6",
      "title": "七阶偏导证书与整能量余项",
      "group": "G2",
      "status": "complete",
      "note": "已验收并合并 · #54",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G2-6.md",
      "dependencyIds": [
        "G2-1",
        "G2-4"
      ],
      "dependencyNote": "G2-1、G2-4 的递推及上界",
      "sliceProgress": {
        "kind": "named",
        "done": 3,
        "total": 3,
        "label": "具名分片已验收"
      }
    },
    {
      "id": "G2-N",
      "title": "三次势的局部严格极小",
      "group": "G2",
      "status": "complete",
      "note": "已验收并合并，闭合的三次势局部严格比较可供 G0-N-A 调用 · #142",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G2-N.md",
      "dependencyIds": [
        "G2-1",
        "G2-4",
        "G2-5"
      ],
      "dependencyNote": "G2-1 的点对公式、G2-4 的导数工具、G2-5 的闭立方体到局部区域传递"
    },
    {
      "id": "G3-1",
      "title": "旋转、两次位移与闭域",
      "group": "G3",
      "status": "complete",
      "note": "已验收并合并 · #22",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G3-1.md",
      "dependencyIds": [
        "G0-1"
      ],
      "dependencyNote": "G0-1"
    },
    {
      "id": "G3-2",
      "title": "三弦能量比较与联合取等",
      "group": "G3",
      "status": "complete",
      "note": "已验收并合并 · #63",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G3-2.md",
      "dependencyIds": [
        "G3-1"
      ],
      "dependencyNote": "G3-1"
    },
    {
      "id": "G3-3",
      "title": "水平移动的交叉弦比较",
      "group": "G3",
      "status": "complete",
      "note": "已验收并合并 · #70",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G3-3.md",
      "dependencyIds": [
        "G3-1",
        "G3-2"
      ],
      "dependencyNote": "G3-1 的区域接口、G3-2 的实幂切线界"
    },
    {
      "id": "G3-4",
      "title": "B42 竖直移动正偏移",
      "group": "G3",
      "status": "complete",
      "note": "已验收并合并 · #68",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G3-4.md",
      "dependencyIds": [
        "G3-1"
      ],
      "dependencyNote": "G3-1 的水平像区域与竖直映射"
    },
    {
      "id": "G3-5",
      "title": "完整对称化与能量取等",
      "group": "G3",
      "status": "complete",
      "note": "已验收并合并 · #77",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G3-5.md",
      "dependencyIds": [
        "G3-1",
        "G3-2",
        "G3-3",
        "G3-4",
        "G3-6"
      ],
      "dependencyNote": "G3-1、G3-2、G3-3、G3-4、G3-6"
    },
    {
      "id": "G3-6",
      "title": "B43 竖直移动负偏移",
      "group": "G3",
      "status": "complete",
      "note": "已验收并合并 · #76",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G3-6.md",
      "dependencyIds": [
        "G3-1",
        "G3-2"
      ],
      "dependencyNote": "G3-1 的水平像区域与竖直映射、G3-2 的实幂切线界"
    },
    {
      "id": "G4-1",
      "title": "对称坐标、弦长与能量",
      "group": "G4",
      "status": "complete",
      "note": "已验收并合并",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G4-1.md",
      "dependencyIds": [
        "G0-1"
      ],
      "dependencyNote": "G0-1"
    },
    {
      "id": "G4-2",
      "title": "Critical I 的严格对角比较",
      "group": "G4",
      "status": "pending",
      "note": "待交付",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G4-2.md",
      "dependencyIds": [
        "G4-1",
        "G4-7",
        "C-3"
      ],
      "dependencyNote": "G4-1、G4-7、C-3"
    },
    {
      "id": "G4-3",
      "title": "空间二阶导数的绝对值界与严格正性",
      "group": "G4",
      "status": "complete",
      "note": "已验收并合并 · #75 · #80",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G4-3.md",
      "dependencyIds": [
        "G4-1"
      ],
      "dependencyNote": "G4-1"
    },
    {
      "id": "G4-4",
      "title": "Critical II 第一段与顶点余项",
      "group": "G4",
      "status": "partial",
      "note": "共用闭盒条件定理与上段证书已合并（1/3 指数段） · #30 · #89",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G4-4.md",
      "dependencyIds": [
        "G4-3",
        "G4-8",
        "C-2"
      ],
      "dependencyNote": "G4-3、G4-8、C-2",
      "sliceProgress": {
        "kind": "named",
        "done": 1,
        "total": 3,
        "label": "具名分片已验收"
      }
    },
    {
      "id": "G4-5",
      "title": "闭临界矩形的参数导数严格负性",
      "group": "G4",
      "status": "complete",
      "note": "已验收并合并 · #24",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G4-5.md",
      "dependencyIds": [
        "G4-1",
        "C-2"
      ],
      "dependencyNote": "G4-1、C-2"
    },
    {
      "id": "G4-6",
      "title": "唯一临界指数与对角线极小值",
      "group": "G4",
      "status": "complete",
      "note": "已验收并合并，唯一临界指数与对角线极小值均已闭合 · #145",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G4-6.md",
      "dependencyIds": [
        "G4-1",
        "G4-3",
        "G4-8",
        "G4-4",
        "G4-5",
        "G4-10"
      ],
      "dependencyNote": "G4-1 的对角能量公式、G4-3 和 G4-8 的二阶界、G4-4 的 s=15 面、G4-5、G4-10"
    },
    {
      "id": "G4-7",
      "title": "Critical I 有理符号证书",
      "group": "G4",
      "status": "complete",
      "note": "已验收并合并 · #124",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G4-7.md",
      "dependencyIds": [
        "G4-1"
      ],
      "dependencyNote": "G4-1"
    },
    {
      "id": "G4-8",
      "title": "指数二阶导数的有理界",
      "group": "G4",
      "status": "complete",
      "note": "已验收并合并 · #27",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G4-8.md",
      "dependencyIds": [
        "G4-1",
        "C-2"
      ],
      "dependencyNote": "G4-1、C-2"
    },
    {
      "id": "G4-9",
      "title": "Critical II 第二段与两段合成",
      "group": "G4",
      "status": "partial",
      "note": "上下侧证书已合并，整项汇总待接入 G4-4 · #149 · #150",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G4-9.md",
      "dependencyIds": [
        "G4-4",
        "C-2"
      ],
      "dependencyNote": "G4-4 的闭盒接口和 s=15 比较、C-2",
      "sliceProgress": {
        "kind": "named",
        "done": 2,
        "total": 2,
        "label": "具名分片已验收"
      }
    },
    {
      "id": "G4-10",
      "title": "右端点的固定竞争见证",
      "group": "G4",
      "status": "complete",
      "note": "已验收并合并",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G4-10.md",
      "dependencyIds": [
        "G4-1",
        "C-2"
      ],
      "dependencyNote": "G4-1、C-2"
    },
    {
      "id": "G5-1",
      "title": "截圆短弧与顶点凸包距离",
      "group": "G5",
      "status": "complete",
      "note": "已验收并合并 · #82",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G5-1.md",
      "dependencyIds": [
        "G0-1"
      ],
      "dependencyNote": "G0-1、Contracts.Block"
    },
    {
      "id": "G5-2",
      "title": "单向顶点替换的误差",
      "group": "G5",
      "status": "complete",
      "note": "已验收并合并，闭合单向顶点替换界已供 G5-3 调用 · #146",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G5-2.md",
      "dependencyIds": [
        "G5-1",
        "G5-4"
      ],
      "dependencyNote": "G5-1、G5-4"
    },
    {
      "id": "G5-3",
      "title": "闭盒能量下界的聚合接入",
      "group": "G5",
      "status": "complete",
      "note": "已验收并合并 · #123",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G5-3.md",
      "dependencyIds": [
        "G5-1",
        "G5-2"
      ],
      "dependencyNote": "G5-1、G5-2"
    },
    {
      "id": "G5-4",
      "title": "凸包直径与盒间内积",
      "group": "G5",
      "status": "complete",
      "note": "已验收并合并 · #44",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G5-4.md",
      "dependencyIds": [
        "G0-1"
      ],
      "dependencyNote": "G0-1；内积界以 HullWeights 为输入"
    },
    {
      "id": "G6-1",
      "title": "母根、闭子盒和范数界",
      "group": "G6",
      "status": "complete",
      "note": "已验收并合并 · #40",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G6-1.md",
      "dependencyIds": [
        "G0-1",
        "G6-2"
      ],
      "dependencyNote": "G0-1、G6-2 的顶点范数界"
    },
    {
      "id": "G6-2",
      "title": "区域叶的精确判定",
      "group": "G6",
      "status": "complete",
      "note": "已验收并合并 · #36",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G6-2.md",
      "dependencyIds": [
        "G0-1"
      ],
      "dependencyNote": "G0-1 的区域接口、公共闭盒坐标"
    },
    {
      "id": "G6-3",
      "title": "定点能量叶及正确性",
      "group": "G6",
      "status": "complete",
      "note": "已验收并合并 · #73",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G6-3.md",
      "dependencyIds": [],
      "dependencyNote": "公共闭盒、球极投影与能量接口"
    },
    {
      "id": "G6-4",
      "title": "前序证书重放与分片覆盖",
      "group": "G6",
      "status": "complete",
      "note": "已验收并合并，前序重放和根盒严格比较已接入 G6-2 与 G5-3 · #143",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G6-4.md",
      "dependencyIds": [
        "G6-2",
        "G6-3",
        "G5-3"
      ],
      "dependencyNote": "公共闭盒分割、G6-2 区域规则、G6-3 能量叶、G5-3 几何下界"
    },
    {
      "id": "G6-5",
      "title": "五势全域比较的汇总接入",
      "group": "G6",
      "status": "conditional",
      "note": "条件组装",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G6-5.md",
      "dependencyIds": [
        "G6-6",
        "G6-7",
        "G6-8",
        "G6-9",
        "G6-10"
      ],
      "dependencyNote": "G6-6、G6-7、G6-8、G6-9、G6-10"
    },
    {
      "id": "G6-6",
      "title": "四次势的全域严格比较",
      "group": "G6",
      "status": "partial",
      "note": "解析覆盖 593/656，另有 A 区 0022020 已验收并已合并，合计 594/656 · #179 · #151 · #156 · #164 · 旧初筛 565 盒",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G6-6.md",
      "dependencyIds": [
        "G6-4"
      ],
      "dependencyNote": "G6-4",
      "sliceProgress": {
        "kind": "leaf",
        "done": 594,
        "total": 656,
        "label": "根盒覆盖（含解析 593 盒）"
      }
    },
    {
      "id": "G6-7",
      "title": "平移五次势的全域严格比较",
      "group": "G6",
      "status": "partial",
      "note": "解析覆盖 593/656，另有 A 区 0022020 的共用证书，合计 594/656，部分已合并 · #152 · #157 · 旧初筛 1501 盒",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G6-7.md",
      "dependencyIds": [
        "G6-4"
      ],
      "dependencyNote": "G6-4",
      "sliceProgress": {
        "kind": "leaf",
        "done": 594,
        "total": 656,
        "label": "根盒覆盖（含解析 593 盒）"
      }
    },
    {
      "id": "G6-8",
      "title": "六次势的全域严格比较",
      "group": "G6",
      "status": "partial",
      "note": "解析覆盖 593/656，另有 A 区 0022020 的共用证书，合计 594/656，部分已合并 · #153 · #158 · 旧初筛 1501 盒",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G6-8.md",
      "dependencyIds": [
        "G6-4"
      ],
      "dependencyNote": "G6-4",
      "sliceProgress": {
        "kind": "leaf",
        "done": 594,
        "total": 656,
        "label": "根盒覆盖（含解析 593 盒）"
      }
    },
    {
      "id": "G6-9",
      "title": "锐势在竞争区外的全域严格比较",
      "group": "G6",
      "status": "partial",
      "note": "解析覆盖 593/656，另有 A 区 0022020 的共用证书，合计 594/656，部分已合并 · #154 · #159 · 旧初筛 1001 盒",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G6-9.md",
      "dependencyIds": [
        "G6-4",
        "G0-1"
      ],
      "dependencyNote": "G6-4、G0-1 的星号区域等式",
      "sliceProgress": {
        "kind": "leaf",
        "done": 594,
        "total": 656,
        "label": "根盒覆盖（含解析 593 盒）"
      }
    },
    {
      "id": "G6-10",
      "title": "双锐势在竞争区的全域严格比较",
      "group": "G6",
      "status": "complete",
      "note": "已验收并合并。txia36079-bot 的双高度证书覆盖全部四盒。 原始双非正根 #174 · [全域定理](../FivePointEnergy/Tasks/G6/Task_G6_10.lean)",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G6-10.md",
      "dependencyIds": [
        "G6-4",
        "G0-1"
      ],
      "dependencyNote": "G6-4、G0-1 的竞争区桥接",
      "sliceProgress": {
        "kind": "leaf",
        "done": 4,
        "total": 4,
        "label": "整势共用证书覆盖的根盒"
      }
    },
    {
      "id": "G6-N",
      "title": "三次势在扩展域的全域严格比较",
      "group": "G6",
      "status": "partial",
      "note": "扩展根 1280 盒由整根定理覆盖，普通根解析覆盖 593/656（含已交付的 32 盒），部分已合并 · #155 · #160 · #161 · #162 · 旧初筛 501 盒",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/G6-N.md",
      "dependencyIds": [
        "G6-4"
      ],
      "dependencyNote": "已有的 Ω* 定义（G0-N 共用）、G6-4 的参数化检查",
      "sliceProgress": {
        "kind": "leaf",
        "done": 1873,
        "total": 1936,
        "label": "根盒覆盖（含解析 1873 盒）"
      }
    },
    {
      "id": "C-1",
      "title": "有限稀疏多项式的正支配",
      "group": "C",
      "status": "shared",
      "note": "完整共用",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/C-1.md",
      "dependencyIds": [],
      "dependencyNote": "Mathlib 的多项式与有限和"
    },
    {
      "id": "C-2",
      "title": "有理实幂与对数区间",
      "group": "C",
      "status": "shared",
      "note": "完整共用",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/C-2.md",
      "dependencyIds": [],
      "dependencyNote": "Mathlib 的实幂、对数和 Taylor 工具"
    },
    {
      "id": "C-3",
      "title": "指数和的变号次数上界",
      "group": "C",
      "status": "shared",
      "note": "完整共用",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/115d9f1307121ca9aa97c76866c366a1681321bb/%E4%BB%BB%E5%8A%A1%E5%8F%91%E5%B8%83/C-3.md",
      "dependencyIds": [],
      "dependencyNote": "Mathlib 的连续性与多项式 Descartes 法则"
    }
  ],
  "pullRequests": [
    {
      "number": 181,
      "title": "G6-6：核验 B− 保留根盒 1012023 的 83 叶证书",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/pull/181",
      "taskId": "G6-6",
      "isDraft": false
    },
    {
      "number": 176,
      "title": "G4-2: Critical I 的严格对角比较（指数和变号次数）",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/pull/176",
      "taskId": "G4-2",
      "isDraft": false
    },
    {
      "number": 173,
      "title": "G2-5: Prove the local quadratic energy comparison",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/pull/173",
      "taskId": "G2-5",
      "isDraft": false
    },
    {
      "number": 171,
      "title": "G4-4: Certify the lower exponent slice",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/pull/171",
      "taskId": "G4-4",
      "isDraft": false
    }
  ],
  "recent": [
    {
      "number": 180,
      "title": "G6-6 至 G6-9：四势共用 0022020 原根证书",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/pull/180",
      "taskId": "G6-6",
      "mergedAt": "2026-12-05T15:35:05Z"
    },
    {
      "number": 179,
      "title": "G6-6: certify retained root 0022020 using pair intervals",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/pull/179",
      "taskId": "G6-6",
      "mergedAt": "2026-12-05T15:21:38Z"
    },
    {
      "number": 178,
      "title": "G6-10：复用 #174 的 58 格高度证书，完成整个竞争区",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/pull/178",
      "taskId": "G6-10",
      "mergedAt": "2026-12-05T15:18:58Z"
    },
    {
      "number": 175,
      "title": "G6 五势共用半球与同侧点对证明，数值认领收缩至 319 份",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/pull/175",
      "taskId": null,
      "mergedAt": "2026-12-05T15:04:25Z"
    },
    {
      "number": 174,
      "title": "G6-10: Certify the negative competition root",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/pull/174",
      "taskId": "G6-10",
      "mergedAt": "2026-12-05T15:01:17Z"
    },
    {
      "number": 170,
      "title": "G4-4 复用指数端面并核定剩余数值计算",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/pull/170",
      "taskId": "G4-4",
      "mergedAt": "2026-12-05T14:35:03Z"
    },
    {
      "number": 168,
      "title": "G2-2: 中心 Hessian 的精确 ℚ(√3) 条目与正定余量 39（LDLᵀ 证书）",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/pull/168",
      "taskId": "G2-2",
      "mergedAt": "2026-12-05T14:34:32Z"
    },
    {
      "number": 169,
      "title": "G6 普通母根整盒解析覆盖与认领清单",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/pull/169",
      "taskId": null,
      "mergedAt": "2026-12-05T14:32:41Z"
    },
    {
      "number": 167,
      "title": "用解析证明裁剪 G4、G6 数值域并同步认领范围",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/pull/167",
      "taskId": null,
      "mergedAt": "2026-12-05T14:07:33Z"
    },
    {
      "number": 158,
      "title": "G6-8：核验B− 第一分量下方外角保留闭盒",
      "url": "https://github.com/Phat-137/Schwartz-5PointEnergy/pull/158",
      "taskId": "G6-8",
      "mergedAt": "2026-12-05T13:26:12Z"
    }
  ],
  "contributors": [
    {
      "login": "shiningdracon",
      "profileUrl": "https://github.com/shiningdracon",
      "avatarUrl": "avatars/78193.png",
      "leanLines": 20685,
      "mergedLeanPRs": 20,
      "isHost": false
    },
    {
      "login": "Phat-137",
      "profileUrl": "https://github.com/Phat-137",
      "avatarUrl": "avatars/59987735.png",
      "leanLines": 19587,
      "mergedLeanPRs": 5,
      "isHost": true
    },
    {
      "login": "txia36079-bot",
      "profileUrl": "https://github.com/txia36079-bot",
      "avatarUrl": "avatars/363140730.png",
      "leanLines": 11512,
      "mergedLeanPRs": 7,
      "isHost": false
    },
    {
      "login": "Fenyutanchan",
      "profileUrl": "https://github.com/Fenyutanchan",
      "avatarUrl": "avatars/32387646.png",
      "leanLines": 10898,
      "mergedLeanPRs": 26,
      "isHost": false
    },
    {
      "login": "tu10ng",
      "profileUrl": "https://github.com/tu10ng",
      "avatarUrl": "avatars/47939948.jpg",
      "leanLines": 7748,
      "mergedLeanPRs": 12,
      "isHost": false
    },
    {
      "login": "cmdpig",
      "profileUrl": "https://github.com/cmdpig",
      "avatarUrl": "avatars/68577631.png",
      "leanLines": 5028,
      "mergedLeanPRs": 4,
      "isHost": false
    },
    {
      "login": "qxli2333",
      "profileUrl": "https://github.com/qxli2333",
      "avatarUrl": "avatars/96010869.jpg",
      "leanLines": 1674,
      "mergedLeanPRs": 5,
      "isHost": false
    },
    {
      "login": "Huasushis",
      "profileUrl": "https://github.com/Huasushis",
      "avatarUrl": "avatars/87814384.jpg",
      "leanLines": 1287,
      "mergedLeanPRs": 9,
      "isHost": false
    },
    {
      "login": "ztary",
      "profileUrl": "https://github.com/ztary",
      "avatarUrl": "avatars/159905363.png",
      "leanLines": 507,
      "mergedLeanPRs": 2,
      "isHost": false
    }
  ]
};
