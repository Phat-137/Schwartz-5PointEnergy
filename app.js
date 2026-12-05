"use strict";

const GROUPS = {
  G0: "公共构型与主定理",
  G1: "插值与双二次势",
  G2: "局部凸性",
  G3: "对称化",
  G4: "临界比较",
  G5: "闭盒几何下界",
  G6: "区域排除与闭覆盖",
  C: "共享证明",
};
const STATES = {
  complete: "已整项合并",
  conditional: "条件证明",
  partial: "部分已合并",
  pending: "待交付",
  shared: "共享证明",
};
const PAGE_SIZE = 10;

const get = (id) => document.getElementById(id);
function element(tag, className, value) {
  const node = document.createElement(tag);
  if (className) node.className = className;
  if (value !== undefined) node.textContent = value;
  return node;
}

function approvedLink(value) {
  try {
    const url = new URL(value);
    return url.protocol === "https:" && url.hostname === "github.com" ? url.href : null;
  } catch {
    return null;
  }
}

function link(value, text) {
  const href = approvedLink(value);
  const node = element(href ? "a" : "span", "", text);
  if (href) node.href = href;
  return node;
}

const timeFormat = new Intl.DateTimeFormat("zh-CN", {
  timeZone: "Asia/Shanghai",
  year: "numeric",
  month: "2-digit",
  day: "2-digit",
  hour: "2-digit",
  minute: "2-digit",
  hourCycle: "h23",
});
function formatTime(value) {
  const date = new Date(value);
  return value && !Number.isNaN(date.valueOf()) ? timeFormat.format(date) : "暂无时间";
}

function totals(tasks) {
  const result = { complete: 0, conditional: 0, partial: 0, pending: 0, shared: 0 };
  for (const task of tasks) result[task.status] += 1;
  return result;
}

function numberMonster(value, className) {
  if (value < 1 || value > 100) return null;
  const art = element("span", `number-monster ${className}`);
  const index = value - 1;
  art.setAttribute("aria-hidden", "true");
  art.dataset.monster = String(value);
  art.style.backgroundPosition = `${(index % 10) * 100 / 9}% ${Math.floor(index / 10) * 100 / 9}%`;
  return art;
}

function drawStats(tasks) {
  const status = totals(tasks);
  const published = tasks.length - status.shared;
  const completion = new Intl.NumberFormat("zh-CN", { style: "percent", maximumFractionDigits: 1 })
    .format(published ? status.complete / published : 0);
  const stats = [
    ["众包任务", published, `另有 ${status.shared} 项共享证明`, ""],
    ["已整项合并", status.complete, `占众包任务 ${completion}`, "complete"],
    ["整项条件证明", status.conditional, "等待接入上游证明", "conditional"],
    ["待完整交付", status.partial + status.pending, `其中 ${status.partial} 项已有部分成果`, ""],
  ];
  for (const [title, value, detail, tone] of stats) {
    const card = element("div", "stat");
    const figure = element("div", "stat-figure");
    figure.append(element("strong", `stat-value ${tone}`, value));
    const art = numberMonster(value, "stat-monster");
    if (art) figure.append(art);
    card.append(element("span", "stat-name", title), figure, element("span", "stat-note", detail));
    get("stats").append(card);
  }
}

function setupTheme() {
  const button = get("theme-switch");
  const label = get("theme-switch-label");
  const root = document.documentElement;
  const preferenceKey = "five-point-energy-theme";

  function applyTheme(retro) {
    root.dataset.theme = retro ? "schwartz" : "standard";
    label.textContent = retro ? "离开结界" : "结界展开";
    document.dispatchEvent(new Event("dashboard-theme-change"));
  }

  try {
    applyTheme(localStorage.getItem(preferenceKey) === "schwartz");
  } catch {
    applyTheme(false);
  }
  button.hidden = false;
  button.addEventListener("click", () => {
    const retro = root.dataset.theme !== "schwartz";
    applyTheme(retro);
    try {
      localStorage.setItem(preferenceKey, root.dataset.theme);
    } catch {
      // The theme still works when the browser restricts file URL storage.
    }
  });
}

function drawGroups(tasks, filterToGroup) {
  for (const [id, title] of Object.entries(GROUPS)) {
    if (id === "C") continue;
    const groupTasks = tasks.filter((task) => task.group === id);
    const counts = totals(groupTasks);
    const pending = counts.partial + counts.pending;
    const button = element("button", "group-row");
    button.type = "button";
    button.setAttribute("aria-label", `${id} ${title}，${counts.complete} 项已整项合并，${counts.conditional} 项条件证明，${pending} 项待完整交付。查看该组任务`);
    const label = element("span", "group-title");
    label.append(element("span", "group-id", id), element("span", "", title));
    const bar = element("span", "bar");
    bar.setAttribute("aria-hidden", "true");
    for (const [state, count] of [["complete", counts.complete], ["conditional", counts.conditional], ["pending", pending]]) {
      if (count === 0) continue;
      const part = element("span", state);
      part.style.flexGrow = count;
      bar.append(part);
    }
    const count = element("span", "group-count");
    count.append(element("strong", "", `${counts.complete} / ${groupTasks.length}`),
      document.createTextNode(counts.conditional ? ` 已合并 · ${counts.conditional} 条件` : " 已合并"));
    button.append(label, bar, count);
    button.addEventListener("click", () => filterToGroup(id));
    get("group-rows").append(button);
  }
}

function taskRow(task) {
  const row = element("tr");
  const title = element("td");
  const status = element("td");
  const label = STATES[task.status];
  title.append(link(task.url, task.title));
  if (task.note && task.note !== label && task.status !== "complete" && task.status !== "shared") {
    title.append(element("span", "mobile-note", task.note));
  }
  status.append(element("span", `tag ${task.status}`, label));
  row.append(element("td", "", task.id), title, status, element("td", "", task.note || label));
  return row;
}

function createTaskControls(tasks) {
  const search = get("task-search");
  const group = get("group-filter");
  const status = get("status-filter");
  const clear = get("clear-filters");
  const prev = get("prev-page");
  const next = get("next-page");
  let page = 1;
  for (const [id, name] of Object.entries(GROUPS)) {
    const option = element("option", "", id === "C" ? name : `${id} ${name}`);
    option.value = id;
    group.append(option);
  }

  function render() {
    const query = search.value.trim().toLocaleLowerCase("zh-CN");
    const selected = tasks.filter((task) => {
      const searchable = `${task.id} ${task.title} ${task.note}`.toLocaleLowerCase("zh-CN");
      return (!query || searchable.includes(query)) && (!group.value || task.group === group.value)
        && (!status.value || task.status === status.value);
    });
    clear.hidden = !(query || group.value || status.value);
    const pages = Math.max(1, Math.ceil(selected.length / PAGE_SIZE));
    page = Math.min(page, pages);
    const start = (page - 1) * PAGE_SIZE;
    const rows = selected.slice(start, start + PAGE_SIZE).map(taskRow);
    if (!rows.length) {
      const row = element("tr");
      const empty = element("td", "empty", "没有符合筛选条件的任务。");
      empty.colSpan = 4;
      row.append(empty);
      rows.push(row);
    }
    get("task-rows").replaceChildren(...rows);
    get("task-count").textContent = selected.length
      ? `共 ${selected.length} 项 · 显示第 ${start + 1}–${Math.min(start + PAGE_SIZE, selected.length)} 项`
      : "共 0 项";
    get("pagination").hidden = pages === 1;
    get("page-label").textContent = `${page} / ${pages}`;
    prev.disabled = page <= 1;
    next.disabled = page >= pages;
  }

  function resetPage() {
    page = 1;
    render();
  }

  search.addEventListener("input", resetPage);
  group.addEventListener("change", resetPage);
  status.addEventListener("change", resetPage);
  clear.addEventListener("click", () => {
    search.value = group.value = status.value = "";
    resetPage();
    search.focus();
  });
  prev.addEventListener("click", () => { page -= 1; render(); });
  next.addEventListener("click", () => { page += 1; render(); });
  render();
  return (id) => {
    search.value = status.value = "";
    group.value = id;
    resetPage();
    window.location.hash = "tasks";
    group.focus({ preventScroll: true });
  };
}

function contributorAvatar({ login, avatarUrl }) {
  const avatar = element("span", "contributor-avatar", login.slice(0, 2).toUpperCase());
  avatar.setAttribute("aria-hidden", "true");
  if (avatarUrl) {
    const image = element("img");
    image.alt = "";
    image.loading = "lazy";
    image.addEventListener("error", () => image.remove(), { once: true });
    image.src = avatarUrl;
    avatar.append(image);
  }
  return avatar;
}

function drawLeaderboard({ contributors = [] }) {
  const rows = get("leaderboard-rows");
  if (!contributors.length) {
    const row = element("tr");
    const cell = element("td", "empty", "暂无贡献人员记录。");
    cell.colSpan = 3;
    row.append(cell);
    rows.append(row);
    return;
  }

  const sorted = [...contributors].sort((a, b) => b.leanLines - a.leanLines || a.login.localeCompare(b.login));
  let rank = 0;
  for (const [index, contributor] of sorted.entries()) {
    if (contributor.leanLines !== sorted[index - 1]?.leanLines) rank = index + 1;
    const row = element("tr");
    row.dataset.rank = rank;

    const place = element("td");
    const badge = element("span", "rank-badge");
    badge.append(element("strong", "rank-number", rank));
    const monster = numberMonster(rank, "rank-monster");
    if (monster) badge.append(monster);
    place.append(badge);

    const name = element("th");
    name.scope = "row";
    const profile = link(contributor.profileUrl, "");
    profile.className = "contributor-profile";
    const label = element("span", "contributor-label");
    label.append(element("span", "contributor-name", contributor.login));
    if (contributor.isHost) label.append(element("span", "contributor-host", "主持人"));
    profile.append(contributorAvatar(contributor), label);
    name.append(profile);

    const lines = element("td", "lean-line-count", contributor.leanLines);
    row.append(place, name, lines);
    rows.append(row);
  }
}

function setNavigation() {
  function sync() {
    const visible = window.location.hash || "#overview";
    for (const item of document.querySelectorAll(".section-nav a")) {
      const current = item.getAttribute("href") === visible;
      item.classList.toggle("current", current);
      if (current) item.setAttribute("aria-current", "location");
      else item.removeAttribute("aria-current");
    }
  }
  window.addEventListener("hashchange", sync);
  sync();
}

function drawConfigurations() {
  const canvas = get("configurations");
  const context = canvas.getContext("2d");
  if (!context) return;
  const { width, height } = canvas;
  const retroPixel = 2;
  const retroWidth = width / retroPixel;
  const retroHeight = height / retroPixel;
  const radius = 111;
  const centerY = 119;
  const pitch = 0.43;
  const sinPitch = Math.sin(pitch);
  const cosPitch = Math.cos(pitch);
  const fadeStart = -0.48;
  const fadeEnd = 0.28;
  const depthStops = [-0.48, -0.32, -0.16, 0, 0.14, 0.28];
  let retro = document.documentElement.dataset.theme === "schwartz";

  function frontWeight(depth) {
    const t = Math.max(0, Math.min(1, (depth - fadeStart) / (fadeEnd - fadeStart)));
    return t * t * (3 - 2 * t);
  }

  function latPoint(latitude, angle) {
    return [
      Math.cos(latitude) * Math.cos(angle),
      Math.cos(latitude) * Math.sin(angle),
      Math.sin(latitude),
    ];
  }

  const models = [
    {
      centerX: 141,
      yaw: 0.34,
      speed: 1,
      retroFill: [255, 229, 211],
      retroGrid: [228, 181, 161],
      retroEdges: [[222, 156, 138], [193, 113, 92], [165, 65, 46], [137, 39, 27]],
      vertices: [
        [0, 0, 1], [0, 0, -1],
        ...Array.from({ length: 3 }, (_, i) => latPoint(0, 0.14 + i * Math.PI * 2 / 3)),
      ],
      edges: [[2, 3], [3, 4], [4, 2], [0, 2], [0, 3], [0, 4], [1, 2], [1, 3], [1, 4]],
    },
    {
      centerX: 451,
      yaw: 0.58,
      speed: -0.83,
      retroFill: [197, 237, 238],
      retroGrid: [158, 207, 214],
      retroEdges: [[136, 180, 203], [104, 144, 187], [57, 97, 161], [25, 47, 143]],
      vertices: [
        [0, 0, 1],
        // G4-10's square-pyramid witness, projected back onto the unit sphere.
        ...Array.from({ length: 4 }, (_, i) => {
          const t = 445 / 512;
          const baseLatitude = Math.asin((t * t - 1) / (1 + t * t));
          return latPoint(baseLatitude, i * Math.PI / 2);
        }),
      ],
      edges: [[1, 2], [2, 3], [3, 4], [4, 1], [0, 1], [0, 2], [0, 3], [0, 4]],
    },
  ];

  function projector(centerX, yaw) {
    const sinYaw = Math.sin(yaw);
    const cosYaw = Math.cos(yaw);
    return ([x, y, z]) => {
      const depth = x * sinYaw + y * cosYaw;
      return [
        centerX + radius * (x * cosYaw - y * sinYaw),
        centerY - radius * (z * cosPitch - depth * sinPitch),
        depth * cosPitch + z * sinPitch,
      ];
    };
  }

  function stroke(target, points) {
    target.beginPath();
    points.forEach(([x, y], index) => index ? target.lineTo(x, y) : target.moveTo(x, y));
    target.stroke();
  }

  const backdrop = document.createElement("canvas");
  const background = backdrop.getContext("2d");

  function visitGridSegments(centerX, visit) {
    const project = projector(centerX, 0.34);
    function drawCurve(pointAt) {
      let last = project(pointAt(0));
      for (let i = 1; i <= 72; i += 1) {
        const point = project(pointAt(i * Math.PI / 36));
        visit(last, point);
        last = point;
      }
    }
    for (const latitude of [-0.64, 0, 0.64]) drawCurve((angle) => latPoint(latitude, angle));
    for (const angle of [0, Math.PI / 3, 2 * Math.PI / 3]) drawCurve((latitude) => latPoint(latitude, angle));
  }

  function drawSphereGrid({ centerX }) {
    const haloRadius = radius * 1.23;
    const halo = background.createRadialGradient(centerX, centerY, radius * 0.5,
      centerX, centerY, haloRadius);
    halo.addColorStop(0, "#7572e527");
    halo.addColorStop(1, "#7774e500");
    background.fillStyle = halo;
    background.fillRect(centerX - haloRadius, centerY - haloRadius, 2 * haloRadius, 2 * haloRadius);

    background.beginPath();
    background.arc(centerX, centerY, radius, 0, Math.PI * 2);
    background.fillStyle = "#495da128";
    background.fill();
    background.strokeStyle = "#a9bafa90";
    background.lineWidth = 1.4;
    background.stroke();

    visitGridSegments(centerX, (last, point) => {
      const opacity = 0.13 + 0.20 * frontWeight((last[2] + point[2]) / 2);
      background.strokeStyle = `rgba(164, 176, 240, ${opacity})`;
      background.lineWidth = 1;
      stroke(background, [last, point]);
    });
  }

  let retroBackdrop;
  let retroFrame;
  const retroOutline = [31, 45, 94];
  const retroNearPoint = [255, 203, 68];
  const retroFarPoint = [235, 160, 68];

  function writePixel(pixels, x, y, color) {
    const offset = (y * retroWidth + x) * 4;
    pixels[offset] = color[0];
    pixels[offset + 1] = color[1];
    pixels[offset + 2] = color[2];
    pixels[offset + 3] = 255;
  }

  function visitLinePixels(a, b, visit) {
    const x = Math.floor(a[0] / retroPixel);
    const y = Math.floor(a[1] / retroPixel);
    const dx = Math.floor(b[0] / retroPixel) - x;
    const dy = Math.floor(b[1] / retroPixel) - y;
    const steps = Math.max(Math.abs(dx), Math.abs(dy), 1);
    const length = Math.hypot(b[0] - a[0], b[1] - a[1]);
    for (let step = 0; step <= steps; step += 1) {
      const t = step / steps;
      visit(x + Math.round(t * dx), y + Math.round(t * dy), t, Math.floor(length * t));
    }
  }

  function drawRetroSphere({ centerX, retroFill, retroGrid }) {
    const x0 = centerX / retroPixel;
    const y0 = centerY / retroPixel;
    const r = radius / retroPixel;
    const innerRadiusSquared = ((radius - 5) / retroPixel) ** 2;
    function distanceSquared(x, y) {
      return (x + 0.5 - x0) ** 2 + (y + 0.5 - y0) ** 2;
    }
    for (let y = Math.floor(y0 - r); y < y0 + r; y += 1) {
      for (let x = Math.floor(x0 - r); x < x0 + r; x += 1) {
        const distance = distanceSquared(x, y);
        if (distance <= r * r) {
          writePixel(retroBackdrop, x, y, distance < innerRadiusSquared ? retroFill : retroOutline);
        }
      }
    }
    visitGridSegments(centerX, (a, b) => {
      visitLinePixels(a, b, (x, y) => {
        if (distanceSquared(x, y) < innerRadiusSquared) writePixel(retroBackdrop, x, y, retroGrid);
      });
    });
  }

  function configureCanvas() {
    canvas.width = retro ? retroWidth : width;
    canvas.height = retro ? retroHeight : height;
    if (retro) {
      if (!retroFrame) {
        retroFrame = context.createImageData(retroWidth, retroHeight);
        retroBackdrop = new Uint8ClampedArray(retroFrame.data.length);
        for (const model of models) drawRetroSphere(model);
      }
      return;
    }
    backdrop.width = width;
    backdrop.height = height;
    for (const model of models) drawSphereGrid(model);
  }

  function chordColor(weight, dashed, ink) {
    const opacity = dashed ? 0.52 * (1 - weight) : 0.95 * weight;
    return `rgba(${ink}, ${opacity})`;
  }

  function drawChord(a, b, dashed, ink) {
    const startWeight = frontWeight(a[2]);
    const endWeight = frontWeight(b[2]);
    const invisible = dashed ? 1 : 0;
    if (startWeight === invisible && endWeight === invisible) return;
    if (a[0] === b[0] && a[1] === b[1]) return;
    if (startWeight === endWeight) {
      context.strokeStyle = chordColor(startWeight, dashed, ink);
    } else {
      const fade = context.createLinearGradient(a[0], a[1], b[0], b[1]);
      fade.addColorStop(0, chordColor(startWeight, dashed, ink));
      for (const depth of depthStops) {
        const fraction = (depth - a[2]) / (b[2] - a[2]);
        if (fraction > 0 && fraction < 1) {
          fade.addColorStop(fraction, chordColor(frontWeight(depth), dashed, ink));
        }
      }
      fade.addColorStop(1, chordColor(endWeight, dashed, ink));
      context.strokeStyle = fade;
    }
    stroke(context, [a, b]);
  }

  function drawModel(model, phase) {
    const points = model.vertices.map(projector(model.centerX, model.yaw + phase * model.speed));
    // Keep each dash anchored to its chord so its opacity can change continuously during rotation.
    context.lineCap = "round";
    context.lineWidth = 1.42;
    context.setLineDash([4.0, 5.4]);
    for (const [start, end] of model.edges) drawChord(points[start], points[end], true, "167, 186, 250");
    context.setLineDash([]);
    context.lineWidth = 2.15;
    for (const [start, end] of model.edges) drawChord(points[start], points[end], false, "225, 218, 255");

    for (const [x, y, depth] of points.sort((a, b) => a[2] - b[2])) {
      const weight = frontWeight(depth);
      context.beginPath();
      context.arc(x, y, 4.15 + 0.65 * weight, 0, Math.PI * 2);
      context.fillStyle = `rgb(${234 + 21 * weight}, ${187 + 36 * weight}, ${131 + 33 * weight})`;
      context.fill();
      context.strokeStyle = `rgba(255, 240, 207, ${0.52 + 0.48 * weight})`;
      context.lineWidth = 1;
      context.stroke();
    }
  }

  function drawRetroModel(pixels, model, phase) {
    const points = model.vertices.map(projector(model.centerX, model.yaw + phase * model.speed));

    // Paint back edges first so a front edge always wins at a crossing.
    for (const solidPass of [false, true]) {
      for (const [start, end] of model.edges) {
        const a = points[start];
        const b = points[end];
        const nearVertical = Math.abs(b[1] - a[1]) > Math.abs(b[0] - a[0]);
        visitLinePixels(a, b, (x, y, t, distance) => {
          const weight = frontWeight(a[2] + t * (b[2] - a[2]));
          const band = Math.min(3, Math.floor(weight * 4));
          const solid = band >= 2;
          if (solid === solidPass && (solid || distance % 20 < 8)) {
            const color = model.retroEdges[band];
            writePixel(pixels, x, y, color);
            if (solid) writePixel(pixels, x + Number(nearVertical), y + Number(!nearVertical), color);
          }
        });
      }
    }

    for (const [x, y, depth] of points.sort((a, b) => a[2] - b[2])) {
      const column = Math.floor(x / retroPixel);
      const row = Math.floor(y / retroPixel);
      const color = depth >= 0 ? retroNearPoint : retroFarPoint;
      for (let dy = -2; dy <= 2; dy += 1) {
        for (let dx = -2; dx <= 2; dx += 1) {
          const distance = dx * dx + dy * dy;
          if (distance <= 5) writePixel(pixels, column + dx, row + dy, distance <= 2 ? color : retroOutline);
        }
      }
    }
  }

  function paint(phase) {
    if (retro) {
      retroFrame.data.set(retroBackdrop);
      for (const model of models) drawRetroModel(retroFrame.data, model, phase);
      context.putImageData(retroFrame, 0, 0);
      return;
    }
    context.clearRect(0, 0, width, height);
    context.drawImage(backdrop, 0, 0, width, height);
    for (const model of models) drawModel(model, phase);
  }

  let inView = true;
  let phase = 0;
  let previousTime = null;
  let frameId = null;

  function advance(time) {
    if (previousTime !== null) phase += Math.min(time - previousTime, 50) * 0.00032;
    previousTime = time;
    paint(phase);
    frameId = window.requestAnimationFrame(advance);
  }

  function updatePlayback() {
    if (inView && !document.hidden) {
      if (frameId === null) frameId = window.requestAnimationFrame(advance);
    } else if (frameId !== null) {
      window.cancelAnimationFrame(frameId);
      frameId = null;
      previousTime = null;
    }
  }

  document.addEventListener("visibilitychange", updatePlayback);
  document.addEventListener("dashboard-theme-change", () => {
    retro = document.documentElement.dataset.theme === "schwartz";
    configureCanvas();
    paint(phase);
  });
  if ("IntersectionObserver" in window) {
    const observer = new IntersectionObserver(([entry]) => {
      inView = entry.isIntersecting;
      updatePlayback();
    });
    observer.observe(canvas);
  }

  configureCanvas();
  paint(phase);
  updatePlayback();
}

function start() {
  setupTheme();
  drawConfigurations();
  setNavigation();
  get("preview-badge").hidden = window.location.protocol !== "file:";
  const data = window.PROJECT_PROGRESS;
  if (!data?.source || !Array.isArray(data.tasks)) {
    get("stats").append(element("p", "notice", "进度数据尚未生成。请运行网页目录中的 refresh_progress.py。"));
    return;
  }
  const snapshotTime = data.source.contributorsAsOf || data.source.activityAsOf || data.source.asOf;
  get("snapshot-date").textContent = `快照时间 ${formatTime(snapshotTime)}（北京时间）`;
  const repoUrl = approvedLink(data.source.repoUrl);
  const revision = data.source.revision;
  if (repoUrl && /^[0-9a-f]{40}$/i.test(revision)) {
    const commit = get("revision-link");
    commit.href = `${repoUrl}/commit/${revision}`;
    commit.textContent = `任务数据 · ${revision.slice(0, 7)}`;
  }
  drawStats(data.tasks);
  const filterToGroup = createTaskControls(data.tasks);
  drawGroups(data.tasks, filterToGroup);
  setupDependencies(data.tasks);
  drawLeaderboard(data);
}

start();
