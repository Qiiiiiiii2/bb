<!DOCTYPE html>
<html lang="zh-CN">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>部分考生初试成绩查询</title>
<!--
  
  纯静态单文件：无网络请求、无官方 Logo/国徽/真实域名，可直接部署到 GitHub Pages。
-->
<style>
:root{--blue:#1a5fb4;--blue-d:#0f4a94;--blue-l:#3b82d6;--bg:#f2f6fb;--line:#d5dfec;--text:#2b3440;--muted:#7a8696;--red:#e02b2b}
*{box-sizing:border-box}
html,body{margin:0}
body{font-family:"Microsoft YaHei","PingFang SC","Helvetica Neue",Arial,sans-serif;background:var(--bg);color:var(--text);min-height:100vh;display:flex;flex-direction:column;line-height:1.6}
.hero{background:linear-gradient(135deg,#0f4a94 0%,#1a5fb4 55%,#3b82d6 100%);color:#fff;text-align:center;padding:38px 16px 34px}
.hero h1{margin:0 0 10px;font-size:28px;font-weight:600;letter-spacing:2px}
.hero p{margin:0;font-size:14px;opacity:.9}
main{flex:1;width:100%;max-width:760px;margin:-18px auto 0;padding:0 16px 32px}
.card{background:#fff;border:1px solid var(--line);border-radius:6px;box-shadow:0 2px 10px rgba(20,60,120,.08);padding:28px 32px}
.row{display:flex;align-items:center;margin-bottom:18px}
.row label{width:96px;text-align:right;padding-right:14px;flex:none;font-size:14px}
.row label .req{color:var(--red);margin-right:3px}
.field{flex:1;display:flex;align-items:center;gap:12px;min-width:0}
input,select{width:100%;height:38px;border:1px solid #c5d0de;border-radius:4px;padding:0 12px;font-size:14px;font-family:inherit;color:var(--text);background:#fff;transition:border-color .15s,box-shadow .15s}
input:focus,select:focus{outline:none;border-color:var(--blue-l);box-shadow:0 0 0 3px rgba(59,130,214,.2)}
.forget{flex:none;color:var(--blue);font-size:13px;text-decoration:none;white-space:nowrap}
.forget:hover{text-decoration:underline}
.forget:focus-visible,.btn:focus-visible{outline:2px solid var(--blue-l);outline-offset:2px}
.tip{margin:6px 0 22px 96px;font-size:12px;color:var(--muted)}
.actions{margin-left:96px;display:flex;gap:12px;flex-wrap:wrap}
.btn{height:40px;min-width:120px;padding:0 26px;border:0;border-radius:4px;background:var(--blue);color:#fff;font-size:15px;font-family:inherit;cursor:pointer;display:inline-flex;align-items:center;justify-content:center;gap:8px;transition:background .15s}
.btn:hover:not(:disabled){background:var(--blue-d)}
.btn:disabled{background:#8fb0d8;cursor:not-allowed}
.btn.ghost{background:#fff;color:var(--blue);border:1px solid var(--blue)}
.btn.ghost:hover:not(:disabled){background:#eaf2fc}
.spin{width:15px;height:15px;border:2px solid rgba(255,255,255,.4);border-top-color:#fff;border-radius:50%;animation:sp .8s linear infinite}
@keyframes sp{to{transform:rotate(360deg)}}
#result{position:relative;display:none;margin-top:24px;border:1px solid var(--line);border-radius:6px;background:#fff;overflow:hidden;box-shadow:0 2px 10px rgba(20,60,120,.08)}
.wm{position:absolute;inset:0;pointer-events:none;z-index:2;background-repeat:repeat}
.res-head{background:#3f86d9;color:#fff;padding:18px 16px;font-size:20px;text-align:center}
.li{display:flex;padding:18px 22px;border-bottom:1px solid #e6ebf2;font-size:16px}
.li b{width:104px;flex:none;font-weight:400}
.li span{flex:1;word-break:break-all}
.res-foot{padding:20px 22px;display:flex;gap:12px;flex-wrap:wrap;justify-content:center}
.res-foot .sim{width:100%;text-align:center}
.res-body{padding:22px 24px}
.info{display:flex;flex-wrap:wrap;gap:8px 32px;margin-bottom:18px;font-size:14px}
.info b{color:var(--muted);font-weight:400}
table{width:100%;border-collapse:collapse;text-align:center;font-size:14px}
th,td{border:1px solid var(--line);padding:12px 8px}
th{background:#eaf2fc;color:var(--blue-d);font-weight:600}
td.total{font-size:24px;font-weight:700;color:var(--blue-d)}
.print-row{margin-top:18px;text-align:right}
.bless{margin-top:20px;padding:16px 20px;background:#f6faff;border-left:4px solid var(--blue-l);border-radius:0 4px 4px 0}
.bless p{margin:0 0 12px;font-size:15px}
.sim{margin-top:10px;font-size:11px;color:#a3adba}
footer{background:#fff;border-top:1px solid var(--line);text-align:center;padding:18px 12px;font-size:12px;color:var(--muted)}
footer div+div{margin-top:2px}
.toast{position:fixed;left:50%;top:24px;transform:translate(-50%,-20px);background:rgba(30,40,55,.92);color:#fff;padding:10px 20px;border-radius:4px;font-size:14px;opacity:0;pointer-events:none;transition:.25s;z-index:9}
.toast.show{opacity:1;transform:translate(-50%,0)}
@media(max-width:640px){
 .hero h1{font-size:21px}
 .card{padding:20px 16px}
 .row{flex-direction:column;align-items:stretch}
 .row label{width:auto;text-align:left;padding:0 0 6px}
 .field{flex-wrap:wrap}
 .tip,.actions{margin-left:0}
 /* 成绩表改为卡片式 */
 table,thead,tbody,tr,td{display:block}
 thead{display:none}
 tr{border:1px solid var(--line);border-radius:6px;overflow:hidden}
 td{border:0;border-bottom:1px solid var(--line);display:flex;justify-content:space-between;text-align:right;padding:10px 14px}
 td:last-child{border-bottom:0}
 td::before{content:attr(data-label);color:var(--muted);font-weight:400}
 .print-row{text-align:center}
}
@media print{.hero,#queryCard,.print-row,.bless button,footer,.toast{display:none!important}body{background:#fff}#result{box-shadow:none;margin:0}}
@media(prefers-reduced-motion:reduce){.spin{animation-duration:2s}*{transition:none!important}}
</style>
</head>
<body>

<header class="hero">
  <h1 id="title"></h1>
  <p>姓名、证件号码、准考证号必填，报考单位选填。</p>
</header>

<main>
  <section class="card" id="queryCard">
    <div class="row">
      <label for="name"><span class="req">*</span>姓名</label>
      <div class="field"><input id="name" type="text" placeholder="请输入" autocomplete="off"></div>
    </div>
    <div class="row">
      <label for="idno"><span class="req">*</span>证件号码</label>
      <div class="field"><input id="idno" type="text" placeholder="请输入" autocomplete="off"></div>
    </div>
    <div class="row">
      <label for="examno"><span class="req">*</span>准考证号</label>
      <div class="field">
        <input id="examno" type="text" placeholder="请输入" autocomplete="off">
        <a href="#" class="forget" id="forget">忘记准考证号?</a>
      </div>
    </div>
    <div class="row">
      <label for="school">报考单位</label>
      <div class="field"><select id="school"><option value="">请选择报考单位</option></select></div>
    </div>
    <p class="tip">本系统所有数据均为招生单位提供，招生单位对查询结果负责解释。</p>
    <div class="actions"><button class="btn" id="queryBtn" type="button">查询</button></div>
  </section>

  <section id="result" aria-live="polite">
    <div class="wm" id="wm"></div>
    <div class="res-head" id="resHead"></div>
    <div id="list"></div>
    <div class="res-foot">
      <button class="btn ghost" id="printBtn" type="button">打印成绩单</button>
      <button class="btn" id="shotBtn" type="button">截图保存好消息</button>
      <div class="sim">本页面为朋友制作的模拟祝福，不是官方成绩。</div>
    </div>
  </section>
</main>

<footer>
  <div>主办单位：教育部学生服务与素质发展中心</div>
  <div id="copy"></div>
</footer>

<div class="toast" id="toast"></div>

<script>
/* ===== CONFIG：只需改这里 ===== */
const CONFIG = {
  year: "2027",
  friendName: “齐婧含”,
  targetSchool: “宁波大学”,
  scores: { politics: 70, english: 72, course1: 231 course2: null }, // course2 填 null 则显示“无”
  courseNames: ["(101)思想政治理论", "(201)英语（一）", "(306)临床医学综合能力（西医）", ""], // 第四门留空显示“无”，
  loadingMs: 1800
};
/* ============================== */

const $ = id => document.getElementById(id);
document.title = CONFIG.year + "年部分考生初试成绩查询";
$("title").textContent = CONFIG.year + "年部分考生初试成绩查询";
$("copy").textContent = "Copyright@2003-" + CONFIG.year + "学信网AllRightsReserved";

// 报考单位：目标院校 + 干扰项
const schools = [CONFIG.targetSchool, "示例大学甲", "示例大学乙", "示例大学丙"];
schools.forEach(s => { const o = document.createElement("option"); o.value = o.textContent = s; $("school").appendChild(o); });

let toastTimer;
function toast(msg){
  const t = $("toast"); t.textContent = msg; t.classList.add("show");
  clearTimeout(toastTimer); toastTimer = setTimeout(() => t.classList.remove("show"), 2200);
}

$("forget").addEventListener("click", e => { e.preventDefault(); toast("朋友帮你记着呢"); });

$("queryBtn").addEventListener("click", () => {
  const btn = $("queryBtn");
  btn.disabled = true;
  btn.innerHTML = '<span class="spin"></span>正在查询，请稍候...';
  $("result").style.display = "none";
  setTimeout(showResult, CONFIG.loadingMs);
});

function showResult(){
  const sc = CONFIG.scores, n = CONFIG.courseNames;
  const vals = [sc.politics, sc.english, sc.course1, sc.course2];
  const total = vals.reduce((a, v) => a + (typeof v === "number" ? v : 0), 0);
  const rnd = len => Array.from({length: len}, () => Math.floor(Math.random() * 10)).join("");
  const name = $("name").value.trim() || CONFIG.friendName;
  const exam = $("examno").value.trim() || rnd(15);
  const sub = i => (n[i] && typeof vals[i] === "number") ? `${n[i]}：${vals[i]}` : "无";
  const rows = [["查询流水号", rnd(16)], ["姓名", name], ["报名号", rnd(15)], ["准考证号", exam],
    ["总分", total], ["第一门", sub(0)], ["第二门", sub(1)], ["第三门", sub(2)], ["第四门", sub(3)], ["备注", "无"]];
  $("resHead").textContent = CONFIG.year + "年部分考生初试成绩查询";
  $("list").innerHTML = rows.map(([l, v]) => `<div class="li"><b>${l}</b><span>${String(v).replace(/[<>&]/g, "")}</span></div>`).join("");
  const wmText = (name + " " + exam).replace(/[<>&]/g, "");
  const svg = `<svg xmlns="http://www.w3.org/2000/svg" width="300" height="170"><text x="150" y="85" text-anchor="middle" transform="rotate(-25 150 85)" font-size="16" fill="#1a5fb4" fill-opacity="0.13" font-family="Microsoft YaHei,PingFang SC,sans-serif">${wmText}</text></svg>`;
  $("wm").style.backgroundImage = "url(\"data:image/svg+xml," + encodeURIComponent(svg) + "\")";
  $("result").style.display = "block";
  const btn = $("queryBtn");
  btn.disabled = false; btn.textContent = "查询";
  const reduce = matchMedia("(prefers-reduced-motion:reduce)").matches;
  $("result").scrollIntoView({ behavior: reduce ? "auto" : "smooth", block: "start" });
}

$("printBtn").addEventListener("click", () => window.print());
$("shotBtn").addEventListener("click", () => toast("快截图发给我！"));
</script>
</body>
</html>
