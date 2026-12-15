// 中文科研简历。排版参考英文版及 tzx/NNJR，许可见文件末尾。
#let name = "雷章越"
#let phone = "+86 159 1853 0509"
#let email = "raymond.zy.lei@outlook.com"
#set document(title: name + "｜科研简历", author: name)
#set page(paper: "a4", margin: (x: 17mm, y: 16mm))
#set text(
  lang: "zh",
  region: "CN",
  font: ((name: "New Computer Modern", covers: "latin-in-cjk"), "Noto Serif SC"),
  size: 11pt,
)
#set par(justify: true, leading: 0.85em, spacing: 8pt)
#set block(spacing: 0pt)
#set list(indent: 0pt, body-indent: 0.95em, spacing: 7pt)

#let ink = rgb("#18334c")
#show heading: set text(size: 13pt, weight: "bold", fill: ink, tracking: 0.08em)
#show heading: set block(
  above: 19pt, below: 11pt, width: 100%,
  inset: (bottom: 4pt), stroke: (bottom: 0.6pt + ink),
)

#let entry(title, date, body) = block(above: 15pt, breakable: false)[
  #grid(
    columns: (1fr, auto),
    column-gutter: 8pt,
    text(weight: "bold", size: 11.5pt, title),
    text(size: 10pt, fill: ink, date),
  )
  #v(8pt)
  #body
]

#align(center)[
  #text(size: 23pt, weight: "bold", tracking: 0.12em, name)
  #v(9pt)
  #link("tel:" + phone.replace(" ", ""))[#phone] #h(7pt)·#h(7pt)
  #link("mailto:" + email)[#email] #h(7pt)·#h(7pt)
  #link("https://www.raymondzylei.me/")[raymondzylei.me]
]

= 教育背景

#entry([中国科学技术大学　少年班学院], [2025.09 至今])[
  计算机科学与技术专业（本科在读），2026 年起在管理学院辅修金融学。

  入选安虹教授创办的华夏计算机科技英才班（从全校同年级 2,116 名学生中选拔 60 人）。

  *GPA*　3.74/4.30　　*平均分*　88.04/100　　*专业排名*　27/147

  *核心课程*　系统程序设计基础（95 分，前 10 名）、线性代数 B1（90 分，前 15 名）
]

#entry([新加坡国立大学　计算学院暑期研习班], [2026.05 – 2026.07])[
  完成《计算机程序的构造和解释》（SICP）课程，学习函数式编程、递归求解与程序抽象。
]

= 科研与项目经历

#entry([NexOS Agent-OS：面向 RISC-V 教学操作系统的智能体内核扩展], [2026.03 – 2026.08])[
  - 设计内核级智能体抽象，为每个进程提供独立上下文和结构化工具调用接口。通过事件循环处理心跳、进程间通信与文件事件，结合优先级和老化机制调度任务。
  - 为 AgentFS 实现语义属性、索引和批量元数据操作。在 20 次 QEMU 启动中完成 10 组 AB/BA 对照实验，元数据操作开销降低 *74.9%*。
  - 搭建四角色 ReproLab 实验流程，用 SHA-256 校验实验记录。对比两种索引方案，AgentOS 的索引速度达到应用层方案的 *16.2 倍*。
]

#entry([医学图像分类中的 ViT 压缩：知识蒸馏与低比特量化], [2026.04])[
  - 在 RetinaMNIST 数据集上训练 #box[ViT-Small] 分类器，对糖尿病视网膜病变进行分级。团队在第二届 CCF 算法能力大赛全国决赛 AI 赛道的模型轻量化挑战中位居前列。
  - 将知识蒸馏与 GPTQ、AWQ 低比特量化相结合，用全精度教师模型指导量化学生模型训练。在 #box[*4 比特*]量化下，学生模型的 *F1 分数高于基线*。
]

#entry([CS229 课程项目：用 PyTorch 和 Burn 实现神经网络], [2026.03 – 2026.07])[
  - 用 PyTorch（Python）和 Burn（Rust）分别实现同一神经网络，对比两种框架在模型定义、训练循环和评估流程上的差异。
]

= 竞赛与荣誉

#grid(
  columns: (1fr, auto, auto),
  column-gutter: 16pt,
  row-gutter: 9pt,
  align: (left, left, right),
  [全国大学生计算机系统能力大赛（操作系统设计赛功能挑战赛道）], [*全国二等奖*], [2026 年夏],
  [第二届 CCF 算法能力大赛全国决赛（本科一年级组）], [*银奖（二等奖）*], [2026 年春],
  [第二届 CCF 算法能力大赛区域赛（本科一年级组）], [*二等奖*], [2025 年秋],
  [中国科大少年班学院 × 深度机智物理智能开放黑客松], [*团队第二名*], [2026 年 12 月],
  [第 41 届全国中学生物理竞赛], [*省一等奖*], [2024 年],
  [全国中学生数学竞赛初赛], [*三等奖*], [2024 年],
)

= 专业技能与语言

#grid(
  columns: (auto, 1fr), column-gutter: 14pt, row-gutter: 9pt,
  [*编程与工具*], [C/C++、Python、Rust、TypeScript、PyTorch、Burn、LaTeX],
  [*课程学习*], [CS229（深度学习部分）、CS231n（面向视觉识别的卷积神经网络）],
  [*语言能力*], [普通话（母语）、粤语（流利）；TOEFL iBT 97（阅读 25、听力 29、口语 23、写作 20）],
)

/*
NNJR — https://github.com/tzx/NNJR
Copyright Timmy Xiao

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the “Software”), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED “AS IS”, WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
*/
