#import "research-layout.typ": site, github, email, certificate, latin

#let name = "雷章越"
#let accent = rgb("#183f64")
#let sans = "Noto Sans SC"

#set document(author: name, title: name + "｜实习简历")
#set page(
  paper: "a4",
  margin: (x: 18mm, top: 16mm, bottom: 19mm),
  footer: context [
    #set text(size: 9pt, fill: luma(95))
    #name #h(1fr) #counter(page).display("1 / 1", both: true)
  ],
)
#set text(lang: "zh", region: "CN", font: (latin, "Noto Serif SC"), size: 11pt)
#set par(leading: 0.7em, spacing: 7pt)
#set list(body-indent: 10pt, spacing: 7pt)
#show strong: set text(weight: 650)
#show link: set text(fill: accent)
#show link: underline.with(offset: 1.7pt, stroke: 0.35pt)
#show heading: set text(font: sans, size: 12pt, weight: 600, fill: accent, tracking: 0.06em)
#show heading: set block(
  width: 100%, above: 16pt, below: 10pt,
  inset: (bottom: 4pt), stroke: (bottom: 0.55pt + accent),
)

#let entry(title, detail, body) = block(above: 13pt, breakable: false)[
  #grid(
    columns: (1fr, auto), column-gutter: 10pt, align: bottom,
    text(font: sans, weight: 600, size: 11.5pt, title),
    text(size: 10pt, detail),
  )
  #body
]

#align(center)[
  #text(size: 23pt, weight: 700, tracking: 0.12em, name)
  #v(10pt)
  #text(size: 10pt)[
    159 1853 0509 #h(6pt)·#h(6pt) #link("mailto:" + email, email) #h(6pt)·#h(6pt)
    #link(site + "/")[raymondzylei.me] #h(6pt)·#h(6pt) #link(github)[GitHub：RaymondzyLei]
  ]
]

= 个人陈述

#v(7em)

= 教育背景

#entry([中国科学技术大学　少年班学院], [2025.09 至今])[
  计算机科学与技术专业，本科二年级，攻读工学学士学位。就读于安虹教授创办的华夏计算机科技英才班，全校同年级 2,116 人中有 60 人入选。

  *绩点 3.74/4.30*　　*专业排名 27/147*　　平均分 88.04/100

  *核心课程：*系统程序设计基础 95 分，课程排名前 10；线性代数 B1 90 分，课程排名前 15。
]

#entry([中国科学技术大学　管理学院金融学辅修], [2026 年至今])[
  修读微观经济学、公司金融和金融计量经济学，学习企业投融资决策与风险收益分析，探索如何将统计建模与计算机技术用于量化交易和金融数据分析。
]

#entry([新加坡国立大学　计算学院暑期研习班], [2026.05.09 – 2026.07.30])[
  完成#certificate("nus-sicp")[《计算机程序的构造和解释》（SICP）]课程。围绕函数式编程与程序抽象，学习如何用递归分解问题、用高阶函数抽取通用的计算过程。
]

= 系统与软件项目

#entry([NexOS Agent-OS｜面向智能体的 RISC-V 操作系统内核扩展], [2026.03 – 2026.08])[
  在 RISC-V 教学操作系统中，为智能体提供任务调度、文件检索和模型调用接口。项目获#certificate("csdc-2026")[全国大学生计算机系统能力大赛全国二等奖]。

  - *进程与调度：*为每个进程维护独立的智能体上下文，用事件循环处理心跳、进程间通信和文件事件。随等待时间提高任务优先级，降低低优先级任务长期得不到调度的风险。
  - *文件系统：*为 AgentFS 实现语义属性、索引和批量元数据操作。在 20 次 QEMU 启动中完成 10 组 AB/BA 交叉对照实验，*元数据操作开销降低 74.9%*，全部运行成功。
  - *性能验证：*在独立的索引对比实验中，内核方案的索引速度达到应用层方案的 #box[*16.2 倍*]。搭建 ReproLab 实验流程，用 SHA-256 关联各次实验记录与产物，方便复核结果。
  - *模型调用：*设计结构化工具调用接口，通过 #box[virtio-serial] 代理连接虚拟机内的智能体与大语言模型服务。
]

#entry([class-arrange｜中国科大排课工具], [#link(github + "/class-arrange")[项目源码]　#link("https://class-arrange.raymondzylei.me/")[在线体验]])[
  用 Python 整合课程与评课数据，以 React 和 TypeScript 实现课表搜索、冲突检测和方案分享。

  - *组合搜索：*在 Web Worker 中枚举课表，增量更新冲突数，用固定容量的最大堆保留最优方案。
  - *算法验证：*用 #link(github + "/class-arrange/blob/HEAD/src/utils/arrangementEngine.test.ts")[320 组对照用例]核对结果与排序。测试遍历 *65,536 种组合*时，最多同时保留 #box[*100 个候选方案*]。
]

#pagebreak()
#set text(size: 10.5pt)
#set par(leading: 0.6em, spacing: 6pt)
#set list(spacing: 6pt)

= 算法与工程实践

#entry([医学图像分类模型压缩｜CCF 算法能力大赛全国决赛], [2026.04])[
  参加第二届 CCF 算法能力大赛全国决赛 AI 赛道的模型轻量化挑战，目标是在降低视觉 Transformer 权重位宽的同时，保留模型区分不同病变程度的能力。

  - *分级任务：*在 RetinaMNIST 数据集上训练 #box[ViT-Small] 分类器，根据眼底照片将糖尿病视网膜病变的严重程度划分为五个等级。
  - *权重量化：*分别采用 GPTQ 和 AWQ 压缩模型权重。GPTQ 在逐层量化时补偿舍入误差，AWQ 根据输入激活调整通道缩放，减少量化对关键权重的影响。
  - *知识蒸馏：*保留全精度模型作为教师，将其学到的分级信息迁移到量化后的学生模型，弥补降低权重精度带来的分类性能损失。
  - *实验结果：*以 F1 分数评估分级效果。经过蒸馏，*4 比特学生模型的 F1 分数高于基线*，团队在该项挑战中位居参赛队伍前列。
]

#entry([CS229 深度学习课程实践｜Python 与 Rust], [2026.03 – 2026.07])[
  - #link(github + "/learn-ml/blob/HEAD/src_py/optimizing-model-parameters.py")[PyTorch 训练与评估]：在 FashionMNIST 上构建包含两个隐藏层的多层感知机，完成服饰图像十分类。用交叉熵损失和随机梯度下降训练，在测试阶段关闭梯度计算，逐轮记录平均损失和分类准确率。
  - #link(github + "/learn-ml/blob/HEAD/src/model.rs")[Rust 与 Burn 模型实现]：实现双层卷积网络的前向计算，用自适应平均池化将特征图统一到 8 × 8，再经全连接层输出十类得分。在 WGPU 后端完成模型初始化。
]

= 竞赛获奖

#grid(
  columns: (1fr, auto, auto), column-gutter: 13pt, row-gutter: 6pt,
  align: (left, left, right),
  [全国大学生计算机系统能力大赛操作系统设计赛 · 功能挑战赛道], [#certificate("csdc-2026")[全国二等奖]], [2026 年],
  [第二届 CCF 算法能力大赛全国决赛 · 本科一年级组], [#certificate("cacc-final")[银奖 / 二等奖]], [2026 年],
  [第二届 CCF 算法能力大赛区域赛 · 本科一年级组], [#certificate("cacc-regional")[二等奖]], [2025 年],
  [中国科大少年班学院 × 深度机智物理智能开放黑客松], [#certificate("ustc-hackathon")[团队第二名]], [2026 年],
  [第 41 届全国中学生物理竞赛], [#certificate("cpho-2024")[省一等奖]], [2024 年],
  [全国中学生数学竞赛初赛], [三等奖], [2024 年],
)

= 专业技能

#grid(
  columns: (auto, 1fr), column-gutter: 12pt, row-gutter: 6pt,
  [*编程语言*], [C/C++、Python、Rust、TypeScript],
  [*系统与开发*], [RISC-V、QEMU、Git、Docker、GitHub Actions、React、Vite、FastAPI、Redis、Vitest、pytest],
  [*AGENT 开发*], [oh-my-pi、mattpocock/skills、Codex、Claude Code、Antigravity、Cursor、TRAE、Qoder、WorkBuddy、OpenCode],
  [*机器学习*], [PyTorch、Burn；相关课程：CS229（机器学习）、CS231n（计算机视觉）],
  [*语言能力*], [普通话（母语）、粤语（流利）、英语（流畅，托福 97 分）],
)

= 认证与课程证书

#let proof(file, label) = box(link(site + "/files/certificates/" + file, label))
#grid(
  columns: (auto, 1fr), column-gutter: 12pt, row-gutter: 6pt,
  [*华为鲲鹏*], [#certificate("kunpeng-hpc")[高性能计算开发者]、#certificate("kunpeng-app")[应用开发者]],
  [*华为昇腾*], [#proof("ascend-operator.pdf")[算子开发者]、#proof("ascend-training.pdf")[训练开发者]、#proof("ascend-inference.pdf")[推理开发者]],
  [*阿里云*], [#proof("aliyun-bailian.png")[百炼智能体应用]、
    #proof("aliyun-rag.png")[RAG 应用构建及优化]、
    #proof("aliyun-spring-ai.png")[Spring AI 入门]、
    #proof("aliyun-polardb.png")[PolarDB 分布式版 V2.0]、
    #proof("aliyun-pai-artlab.png")[PAI ArtLab 设计基础]、
    #proof("aliyun-vision-basic.png")[VISION 设计入门]、
    #proof("aliyun-vision-advanced.png")[VISION 设计进阶]、
    #proof("aliyun-content.png")[大模型内容创作]],
  [*Google*], [#proof("google-gemini.pdf")[Gemini 高校学生认证]、
    #proof("google-discover-ai.pdf")[探索日常生活中的人工智能]],
  [*HackerRank*], [#proof("hackerrank-python.pdf")[Python 基础]、
    #proof("hackerrank-sql.pdf")[SQL 基础]、
    #proof("hackerrank-problem-solving.pdf")[问题解决基础]],
  [*Hugging Face*], [#proof("hf-agents.png")[智能体基础]、
    #proof("hf-mcp.png")[MCP 基础]、
    #proof("hf-mcp-automation.png")[MCP 生产自动化]、
    #proof("hf-llm.png")[大语言模型基础]、
    #proof("hf-fine-tuning.png")[语言模型微调]、
    #proof("hf-sft.png")[监督微调]、
    #proof("hf-preference.png")[偏好对齐]、
    #proof("hf-grpo.png")[GRPO 基础]、
    #proof("hf-vlm.png")[视觉语言模型]、
    #proof("hf-robotics.png")[经典机器人学]],
)
