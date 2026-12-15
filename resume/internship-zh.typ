#import "research-layout.typ": site, github, email, certificate, latin

#let name = "雷章越"
#let role = "系统软件开发实习生"
#let accent = rgb("#183f64")
#let sans = "Noto Sans SC"

#set document(author: name, title: name + "｜" + role)
#set page(paper: "a4", margin: (x: 17mm, y: 15mm))
#set text(lang: "zh", region: "CN", font: (latin, "Noto Serif SC"), size: 10.5pt)
#set par(leading: 0.78em, spacing: 8.5pt)
#set list(body-indent: 9pt, spacing: 8pt)
#show strong: set text(weight: 650)
#show link: set text(fill: accent)
#show link: underline.with(offset: 1.7pt, stroke: 0.35pt)
#show heading: set text(font: sans, size: 12pt, weight: 600, fill: accent, tracking: 0.06em)
#show heading: set block(
  width: 100%, above: 18pt, below: 11pt,
  inset: (bottom: 4pt), stroke: (bottom: 0.55pt + accent),
)

#let entry(title, detail, body) = block(above: 14pt, breakable: false)[
  #grid(
    columns: (1fr, auto), column-gutter: 10pt, align: bottom,
    text(font: sans, weight: 600, size: 11pt, title),
    text(size: 10pt, detail),
  )
  #body
]

#grid(
  columns: (1fr, auto), align: bottom,
  text(size: 23pt, weight: 700, tracking: 0.12em, name),
  text(font: sans, weight: 500, size: 12pt, fill: accent)[求职意向：#role],
)
#v(9pt)
#text(size: 10pt)[
  159 1853 0509 #h(1fr) #link("mailto:" + email, email) #h(1fr)
  #link(site + "/")[raymondzylei.me] #h(1fr) #link(github)[GitHub：RaymondzyLei]
]

= 教育背景

#entry([中国科学技术大学　少年班学院], [2025.09 至今])[
  计算机科学与技术专业，华夏计算机科技英才班，本科二年级。在管理学院辅修金融学。

  *绩点 3.74/4.30*　专业排名 27/147　系统程序设计基础 95 分（前 10 名）　线性代数 B1 90 分
]

#entry([新加坡国立大学　计算学院暑期研习班], [2026.05 – 2026.07])[
  完成#certificate("nus-sicp")[《计算机程序的构造和解释》（SICP）]课程，学习函数式编程、递归求解与程序抽象。
]

= 项目经历

#entry([NexOS Agent-OS｜面向智能体的 RISC-V 操作系统内核扩展], [2026.03 – 2026.08])[
  - 为智能体设计内核接口，隔离各进程的上下文，支持结构化工具调用。通过事件循环处理心跳、进程间通信和文件事件，逐步提高等待任务的优先级，避免低优先级任务长期得不到调度。
  - 为 AgentFS 实现语义属性、索引和批量元数据操作。在 20 次 QEMU 启动中完成 10 组 AB/BA 交叉对照实验，*元数据操作开销降低 74.9%*。
  - 对比内核与应用层两种索引实现，内核方案的索引速度达到应用层的 #box[*16.2 倍*]。搭建 ReproLab 实验流程，用 SHA-256 将各次实验记录与对应产物关联，方便复核结果。
  - 基于 #box[virtio-serial] 实现大语言模型代理，使虚拟机内的智能体能够调用模型服务。
]

#entry([class-arrange｜中国科大排课工具], [#link(github + "/class-arrange")[项目源码]　#link("https://class-arrange.raymondzylei.me/")[在线体验]])[
  - 用 Python 整合开课信息、培养方案和课程评分，按学期生成静态数据。用 React 和 TypeScript 实现浏览器端排课，学生无需登录即可筛选课程、检测冲突并分享课表。
  - 将教学班组合搜索移至 Web Worker，避免阻塞页面交互。预先计算上课时间区间，切换教学班时只更新受影响的冲突计数，无需为每个组合重新扫描整张课表。
  - 用容量受限的最大堆保留最优的若干方案，无需存储并排序全部组合。先按不可用时段和课程冲突数排序，再考虑跨校区通勤、早课和空闲半天等偏好。
  - 为分享链接设计课表快照。导入前核对最新开课数据，跳过已停开的教学班并提示用户，一次性导入其余有效课程。
]

#entry([医学图像分类模型压缩｜CCF 算法能力大赛全国决赛], [2026.04])[
  - 在 RetinaMNIST 上训练 #box[ViT-Small] 分类器，用于糖尿病视网膜病变分级。
  - 采用 GPTQ 和 AWQ 进行低比特量化，用全精度教师模型指导量化学生模型训练。在 #box[*4 比特*]量化下，学生模型的 #box[*F1 分数高于基线*]。
]

= 竞赛获奖

#grid(
  columns: (1fr, auto, auto), column-gutter: 15pt, row-gutter: 9pt,
  align: (left, left, right),
  [全国大学生计算机系统能力大赛操作系统设计赛（功能挑战赛道）], [#certificate("csdc-2026")[全国二等奖]], [2026 年],
  [第二届 CCF 算法能力大赛全国决赛（本科一年级组）], [#certificate("cacc-final")[银奖（二等奖）]], [2026 年],
  [中国科大少年班学院 × 深度机智物理智能开放黑客松], [#certificate("ustc-hackathon")[团队第二名]], [2026 年],
  [第二届 CCF 算法能力大赛区域赛（本科一年级组）], [#certificate("cacc-regional")[二等奖]], [2025 年],
)

= 专业技能

#grid(
  columns: (auto, 1fr), column-gutter: 14pt, row-gutter: 9pt,
  [*编程语言*], [C/C++、Python、Rust、TypeScript],
  [*框架与工具*], [QEMU、Git、Docker、PyTorch、React、Vitest、pytest],
  [*开发者认证*], [华为鲲鹏#certificate("kunpeng-hpc")[高性能计算开发者]、#certificate("kunpeng-app")[应用开发者]],
  [*语言能力*], [英语（托福 97 分）、普通话（母语）、粤语（流利）],
)
