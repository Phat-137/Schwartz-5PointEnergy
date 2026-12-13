"use strict";

function setupDependencies(tasks) {
  const taskById = new Map(tasks.map((task) => [task.id, task]));
  const usersById = new Map(tasks.map((task) => [task.id, []]));
  for (const task of tasks) {
    for (const input of task.dependencyIds ?? []) usersById.get(input)?.push(task.id);
  }

  const selector = get("dependency-task");
  const route = get("dependency-route");
  const detail = get("dependency-detail");
  const rootButton = get("dependency-root");
  const routeButtons = Array.from(document.querySelectorAll("[data-route]"));
  const groupIds = (group) => tasks.filter((task) => task.group === group && !task.id.endsWith("-N")).map((task) => task.id);
  const block = (id, code, title, ids = [id]) => ({ id, code, title, ids });
  const singleton = (id) => block(id, id, taskById.get(id).title);
  const positiveTarget = singleton("G0-4");

  const routes = {
    positive: {
      label: "正指数主定理",
      target: positiveTarget.id,
      columns: [
        [block("G0-1", "G0 · 前置", "公共构型与几何", ["G0-1", "G0-2", "G0-3"]), block("C-1", "C", "共享证明", groupIds("C"))],
        [block("G1-4", "G1", "插值与双二次势", groupIds("G1")), block("G3-5", "G3", "对称化", groupIds("G3")), block("G5-3", "G5", "闭盒能量下界", groupIds("G5"))],
        [block("G2-5", "G2", "局部凸性", groupIds("G2")), block("G4-2", "G4", "临界比较", groupIds("G4")), block("G6-5", "G6", "区域排除与数值覆盖", groupIds("G6"))],
        [positiveTarget],
      ],
    },
    numerical: {
      label: "G5–G6 数值验证",
      target: "G6-5",
      columns: [
        [block("G5-3", "G5", "闭盒能量下界", groupIds("G5")), block("G6-2", "G6-1 · G6-2", "闭盒与区域判定", ["G6-1", "G6-2"]), singleton("G6-3")],
        [singleton("G6-4")],
        [
          block("G6-6", "G6-6", "四次势覆盖"),
          block("G6-7", "G6-7", "平移五次势覆盖"),
          block("G6-8", "G6-8", "六次势覆盖"),
          block("G6-9", "G6-9", "锐势覆盖"),
          block("G6-10", "G6-10", "双锐势覆盖"),
        ],
        [singleton("G6-5")],
      ],
    },
    negative: {
      label: "负指数与辅助势",
      target: "G0-N-A",
      columns: [
        [block("G0-2", "G0 · 前置", "构型与归一化", ["G0-1", "G0-2"]), block("G1-10", "G1 · 前置", "插值与双二次势工具", ["G1-1", "G1-10", "C-2"]), singleton("G2-5"), singleton("G6-4")],
        [singleton("G0-N"), singleton("G1-N"), singleton("G2-N"), singleton("G6-N"), positiveTarget],
        [singleton("G0-N-A")],
      ],
    },
  };
  let graph = null;
  let resizeObserver = null;

  for (const task of tasks) {
    const option = element("option", "", task.id + " · " + task.title);
    option.value = task.id;
    selector.append(option);
  }

  function chip(id) {
    const task = taskById.get(id);
    const button = element("button", "dependency-chip " + task.status, id);
    button.type = "button";
    button.title = task.title + " · " + STATES[task.status];
    button.setAttribute("aria-label", id + " " + button.title);
    button.addEventListener("click", () => {
      selectTask(id);
      selector.focus();
    });
    return button;
  }

  function detailColumn(title, ids, emptyMessage) {
    const column = element("div", "dependency-detail-column");
    column.append(element("h4", "", title));
    if (ids.length) {
      const links = element("div", "dependency-chips");
      links.append(...ids.map(chip));
      column.append(links);
    } else {
      column.append(element("p", "", emptyMessage));
    }
    return column;
  }

  function selectTask(id) {
    const task = taskById.get(id);
    if (!task) return;
    selector.value = id;
    get("dependency-link").href = approvedLink(task.url) || "https://github.com/Phat-137/Schwartz-5PointEnergy/blob/crowdsourcing-final/TASKS.md";
    const name = element("div", "dependency-task-name");
    name.append(element("h3", "", id + " · " + task.title),
      element("span", "tag " + task.status, STATES[task.status]));
    const relation = element("div", "dependency-relation");
    const inputIds = task.dependencyIds ?? [];
    const note = task.dependencyNote;
    const inputs = detailColumn("直接前置", inputIds, note || "无登记前置任务");
    if (inputIds.length && note && note !== inputIds.join("、")) {
      inputs.append(element("p", "dependency-note", note));
    }
    relation.append(inputs, detailColumn("直接下游", usersById.get(id), "无登记下游任务"));
    detail.replaceChildren(name, relation);

    if (graph) {
      const selected = graph.owners.get(id);
      for (const [key, node] of graph.nodes) {
        node.setAttribute("aria-pressed", String(key === selected));
      }
      for (const edge of graph.edges) {
        edge.path.classList.toggle("is-linked", edge.from === selected || edge.to === selected);
      }
    }
    rootButton.disabled = route.dataset.root === id;
  }

  function hasFullRootCoverage(task) {
    const progress = task?.sliceProgress;
    return progress?.kind === "leaf" && progress.total > 0 && progress.done === progress.total;
  }

  function progressForMembers(members) {
    if (members.length === 1 && members[0].id === "G6-5") {
      const potentials = (members[0].dependencyIds ?? []).map((id) => taskById.get(id));
      if (potentials.length < 2) return [];
      return [{
        label: "根盒已齐的势",
        done: potentials.filter(hasFullRootCoverage).length,
        total: potentials.length,
      }, {
        label: "全域比较定理已验收",
        done: potentials.filter((task) => task?.status === "complete").length,
        total: potentials.length,
      }];
    }

    const totals = new Map();
    for (const task of members) {
      const progress = task.sliceProgress;
      if (!progress || progress.total < 2) continue;
      const { kind, label, done, total, analytic = 0, certificate = 0 } = progress;
      const sum = totals.get(kind) ?? { kind, label, done: 0, total: 0, analytic: 0, certificate: 0 };
      sum.done += done;
      sum.total += total;
      sum.analytic += analytic;
      sum.certificate += certificate;
      totals.set(kind, sum);
    }
    return Array.from(totals.values());
  }

  function progressBox({ kind, label, done, total, analytic, certificate }) {
    const progress = element("span", "roadmap-progress");
    const legend = element("span", "roadmap-progress-legend");
    legend.append(element("span", "", label),
      element("strong", "", `${done} / ${total}`));
    const bar = element("span", "roadmap-progress-track");
    bar.setAttribute("aria-hidden", "true");
    const segments = kind === "leaf" && analytic + certificate === done
      ? [[analytic, "analytic"], [certificate, "certificate"]]
      : [[done, ""]];
    for (const [count, method] of segments) {
      if (!count) continue;
      const fill = element("span", "roadmap-progress-fill " + method);
      fill.style.width = (100 * count / total) + "%";
      bar.append(fill);
    }
    progress.append(legend, bar);
    if (kind === "leaf" && analytic + certificate === done) {
      const breakdown = element("span", "roadmap-progress-breakdown");
      breakdown.append(element("span", "analytic", `解析 ${analytic}`),
        element("span", "certificate", `证书 ${certificate}`),
        element("span", "remaining", `待交 ${total - done}`));
      progress.append(breakdown);
    }
    return progress;
  }

  function moduleButton(module, target) {
    const task = taskById.get(module.id);
    const members = module.ids.map((id) => taskById.get(id));
    const button = element("button", "roadmap-module " + (module.id === target ? "roadmap-target " : "") + (members.length === 1 ? task.status : "roadmap-group"));
    button.type = "button";
    button.dataset.taskId = module.id;
    button.setAttribute("aria-pressed", "false");
    button.append(element("span", "roadmap-code", module.code), element("span", "roadmap-module-title", module.title));
    if (members.length === 1) {
      const label = task.status === "partial" && hasFullRootCoverage(task)
        ? "根盒已齐，整势待验收"
        : STATES[task.status];
      button.append(element("span", "roadmap-status " + task.status, label));
    }
    for (const progress of progressForMembers(members)) button.append(progressBox(progress));
    button.title = module.id + " · " + task.title;
    button.addEventListener("click", () => selectTask(module.id));
    return button;
  }

  function directEdges(columns, owners) {
    const levels = new Map(columns.flatMap((column, level) => column.map((item) => [item.id, level])));
    const edges = new Map();
    for (const task of tasks) {
      const to = owners.get(task.id);
      if (!to) continue;
      for (const id of task.dependencyIds ?? []) {
        const from = owners.get(id);
        if (from && levels.get(from) < levels.get(to)) {
          edges.set(from + "/" + to, { from, to, fromLevel: levels.get(from), toLevel: levels.get(to) });
        }
      }
    }

    // Keep group routes legible by omitting arrows whose reachability is already visible.
    const all = Array.from(edges.values());
    return all.filter((edge) => {
      const open = all.filter((item) => item.from === edge.from && item.to !== edge.to).map((item) => item.to);
      const visited = new Set(open);
      for (const node of open) {
        if (node === edge.to) return false;
        for (const next of all) {
          if (next.from === node && !visited.has(next.to)) {
            visited.add(next.to);
            open.push(next.to);
          }
        }
      }
      return true;
    });
  }

  const svgNode = (name) => document.createElementNS("http://www.w3.org/2000/svg", name);
  function arrowMarker(id, color) {
    const marker = svgNode("marker");
    marker.id = id;
    for (const [key, value] of Object.entries({ markerWidth: 8, markerHeight: 8, refX: 7, refY: 4, orient: "auto", markerUnits: "userSpaceOnUse" })) {
      marker.setAttribute(key, value);
    }
    const point = svgNode("path");
    point.setAttribute("d", "M 0 0 L 8 4 L 0 8 z");
    point.setAttribute("fill", color);
    marker.append(point);
    return marker;
  }

  function redrawArrows(view) {
    const { plane, svg, nodes, edges } = view;
    const origin = plane.getBoundingClientRect();
    if (!origin.width) return;
    svg.setAttribute("viewBox", "0 0 " + origin.width + " " + origin.height);
    const positions = new Map();
    for (const [id, node] of nodes) {
      const box = node.getBoundingClientRect();
      positions.set(id, { left: box.left - origin.left, right: box.right - origin.left, top: box.top - origin.top, height: box.height });
    }

    function port(id, key, edge) {
      const node = positions.get(id);
      const opposite = key === "from" ? "to" : "from";
      const group = edges.filter((item) => item[key] === id)
        .sort((a, b) => positions.get(a[opposite]).top - positions.get(b[opposite]).top);
      const spread = Math.min(10, (node.height - 18) / Math.max(1, group.length));
      return node.top + node.height / 2 + (group.indexOf(edge) - (group.length - 1) / 2) * spread;
    }

    const adjacent = new Map();
    for (const edge of edges) {
      if (edge.lane !== undefined) continue;
      if (!adjacent.has(edge.fromLevel)) adjacent.set(edge.fromLevel, []);
      adjacent.get(edge.fromLevel).push(edge);
    }
    for (const gap of adjacent.values()) {
      gap.sort((a, b) => (positions.get(a.from).top + positions.get(a.to).top) -
        (positions.get(b.from).top + positions.get(b.to).top));
    }

    for (const edge of edges) {
      const x1 = positions.get(edge.from).right;
      const x2 = positions.get(edge.to).left - 4;
      const y1 = port(edge.from, "from", edge);
      const y2 = port(edge.to, "to", edge);
      if (edge.lane !== undefined) {
        const laneY = 9 + edge.lane * 10;
        const offset = 7 + (edge.lane % 4) * 4;
        edge.path.setAttribute("d", "M " + x1 + " " + y1 + " H " + (x1 + offset) + " V " + laneY + " H " + (x2 - offset) + " V " + y2 + " H " + x2);
      } else {
        const gap = adjacent.get(edge.fromLevel);
        const ratio = (gap.indexOf(edge) + 1) / (gap.length + 1);
        const turn = Math.round(x1 + 3 + (x2 - x1 - 6) * ratio);
        edge.path.setAttribute("d", "M " + x1 + " " + y1 + " H " + turn + " V " + y2 + " H " + x2);
      }
    }
  }

  function showRoadmap({ label, target, columns }, routeName, detailMode = false) {
    const owners = new Map();
    for (const item of columns.flat()) {
      for (const id of item.ids) owners.set(id, item.id);
    }
    const edges = directEdges(columns, owners);
    const plane = element("div", "roadmap-plane");
    const scroller = element("div", "roadmap-scroll");
    scroller.setAttribute("role", "region");
    scroller.setAttribute("aria-label", label + "，箭头从前置模块指向下游模块");
    scroller.tabIndex = 0;
    const columnsElement = element("div", "roadmap-columns");
    columnsElement.style.setProperty("--roadmap-stages", columns.length);
    const nodes = new Map();
    for (const items of columns) {
      const column = element("div", "roadmap-column");
      for (const item of items) {
        const node = moduleButton(item, target);
        nodes.set(item.id, node);
        column.append(node);
      }
      columnsElement.append(column);
    }

    const svg = svgNode("svg");
    svg.classList.add("roadmap-arrows");
    svg.setAttribute("aria-hidden", "true");
    const defs = svgNode("defs");
    defs.append(arrowMarker("roadmap-arrow", "#9ba9c5"), arrowMarker("roadmap-arrow-active", "#5a42bb"));
    svg.append(defs);
    let lanes = 0;
    for (const edge of edges) {
      edge.path = svgNode("path");
      edge.path.classList.add("roadmap-arrow");
      if (edge.toLevel - edge.fromLevel > 1) edge.lane = lanes++;
      svg.append(edge.path);
    }
    columnsElement.style.setProperty("--roadmap-lanes", lanes * 10 + "px");
    plane.append(columnsElement, svg);
    scroller.append(plane);
    route.dataset.root = detailMode ? target : "";
    route.replaceChildren(scroller);
    for (const button of routeButtons) {
      button.setAttribute("aria-pressed", String(button.dataset.route === routeName));
    }

    graph = { plane, svg, nodes, owners, edges };
    if (resizeObserver) resizeObserver.disconnect();
    resizeObserver = new ResizeObserver(() => redrawArrows(graph));
    resizeObserver.observe(plane);
    redrawArrows(graph);
    selectTask(target);
  }

  selector.addEventListener("change", () => selectTask(selector.value));
  rootButton.addEventListener("click", () => {
    const id = selector.value;
    const columns = [(taskById.get(id).dependencyIds ?? []).map(singleton), [singleton(id)], usersById.get(id).map(singleton)].filter((column) => column.length);
    showRoadmap({ label: id + " 的直接依赖路线", target: id, columns }, null, true);
    graph.nodes.get(id).focus();
  });
  for (const button of routeButtons) {
    button.addEventListener("click", () => {
      const key = button.dataset.route;
      showRoadmap(routes[key], key);
    });
  }
  showRoadmap(routes.positive, "positive");
}
