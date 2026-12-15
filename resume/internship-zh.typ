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
#set par(leading: 0.8em, spacing: 9pt)
#set list(body-indent: 10pt, spacing: 9pt)
#show strong: set text(weight: 650)
#show link: set text(fill: accent)
#show link: underline.with(offset: 1.7pt, stroke: 0.35pt)
#show heading: set text(font: sans, size: 12pt, weight: 600, fill: accent, tracking: 0.06em)
#show heading: set block(
  width: 100%, above: 20pt, below: 12pt,
  inset: (bottom: 4pt), stroke: (bottom: 0.55pt + accent),
)

#let entry(title, detail, body) = block(above: 16pt, breakable: false)[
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

= 教育背景

#entry([中国科学技术大学　少年班学院], [2025.09 至今])[
  计算机科学与技术专业，本科二年级。入选华夏计算机科技英才班（同年级 2,116 人中选拔 60 人）。

  *绩点 3.74/4.30*　　*专业排名 27/147*　　平均分 88.04/100

  核心课程：系统程序设计基础（95 分，前 10 名）、线性代数 B1（90 分，前 15 名）。
]

#entry([中国科学技术大学　管理学院金融学辅修], [2026 年至今])[
  修读微观经济学、公司金融和金融计量经济学，关注计算方法在量化交易中的应用。
]

#entry([新加坡国立大学　计算学院暑期研习班], [2026.05 – 2026.07])[
  完成#certificate("nus-sicp")[《计算机程序的构造和解释》（SICP）]课程，学习函数式编程、递归求解与程序抽象。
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
  当一门课有多个可选教学班时，在浏览器中搜索并比较课表，支持按跨校区通勤、早课和空闲半天等偏好推荐方案。

  - *数据处理：*用 Python 整合开课、培养方案与评课数据，按学期生成静态文件。将同课程、同时间的教学班合并为一个排课选项，仍按课堂号分别匹配教师评分。
  - *组合搜索：*在 Web Worker 中枚举方案，预计算上课时间区间，切换教学班时增量更新冲突数。用容量受限的最大堆保留排名靠前的方案，避免存储并排序全部组合。
  - *正确性验证：*用 40 组固定随机种子和 8 种偏好组合构造 #link(github + "/class-arrange/blob/HEAD/src/utils/arrangementEngine.test.ts")[320 组对照用例]，逐项核对结果与排序。在 8 门课各有 4 个选项的测试中，遍历 *65,536 种组合*，同时保留的候选方案最多为 *100 个*。
  - *前端实现：*用 React 和 TypeScript 构建课表，以动态行高的虚拟列表展示课程。分享链接只包含课表快照；导入时跳过已停开的课堂并提示用户，不覆盖对方的个人偏好。
]

#pagebreak()

= 算法与工程实践

#entry([医学图像分类模型压缩｜CCF 算法能力大赛全国决赛], [2026.04])[
  - 面向糖尿病视网膜病变分级，在 RetinaMNIST 数据集上训练 #box[ViT-Small] 分类器，采用 GPTQ 和 AWQ 进行低比特量化。
  - 以全精度模型为教师，指导量化学生模型训练，弥补压缩带来的精度损失。在 #box[*4 比特*]量化下，学生模型的 #box[*F1 分数高于基线*]。
]

#entry([CS229 深度学习课程实践｜Python 与 Rust], [2026.03 – 2026.07])[
  - #link(github + "/learn-ml/blob/HEAD/src_py/optimizing-model-parameters.py")[PyTorch 训练与评估]：在 FashionMNIST 上构建包含两个隐藏层的多层感知机，完成服饰图像十分类。用交叉熵损失和随机梯度下降训练，在测试阶段关闭梯度计算，逐轮记录平均损失和分类准确率。
  - #link(github + "/learn-ml/blob/HEAD/src/model.rs")[Rust 与 Burn 模型实现]：实现双层卷积网络的前向计算，用自适应平均池化将特征图统一到 8 × 8，再经全连接层输出十类得分。在 WGPU 后端完成模型初始化。
]

#entry([双语个人主页｜静态站点开发与部署], [#link(github + "/RaymondzyLei.github.io")[项目源码]　#link(site + "/")[访问网站]])[
  - 用 TypeScript 和 Vite 构建响应式单页网站。根据浏览器语言或已保存的偏好显示中英文内容，切换语言时同步更新简历入口，保留原有简历和项目短链接。
  - 项目和证书预览支持鼠标悬停和键盘聚焦。用 Canvas 绘制交互背景，指针效果稳定后停止请求动画帧；触屏或系统开启减弱动效时仅显示静态点阵。
  - 将 GitHub Actions 的构建和部署分为两个任务，先运行类型检查并打包站点，再由部署任务读取构建产物。只有主分支可以更新 GitHub Pages 正式站点。
]

= 竞赛获奖

#grid(
  columns: (1fr, auto, auto), column-gutter: 13pt, row-gutter: 10pt,
  align: (left, left, right),
  [全国大学生计算机系统能力大赛操作系统设计赛（功能挑战赛道）], [#certificate("csdc-2026")[全国二等奖]], [2026 年],
  [第二届 CCF 算法能力大赛全国决赛（本科一年级组）], [#certificate("cacc-final")[银奖（二等奖）]], [2026 年],
  [第二届 CCF 算法能力大赛区域赛（本科一年级组）], [#certificate("cacc-regional")[二等奖]], [2025 年],
  [中国科大少年班学院 × 深度机智物理智能开放黑客松], [#certificate("ustc-hackathon")[团队第二名]], [2026 年],
  [第 41 届全国中学生物理竞赛], [#certificate("cpho-2024")[省一等奖]], [2024 年],
  [全国中学生数学竞赛初赛], [三等奖], [2024 年],
)

= 专业技能

#grid(
  columns: (auto, 1fr), column-gutter: 14pt, row-gutter: 10pt,
  [*编程语言*], [C/C++、Python、Rust、TypeScript],
  [*系统与工具*], [RISC-V、QEMU、Git、Docker、GitHub Actions],
  [*开发与测试*], [React、Vite、FastAPI、Redis、Vitest、pytest],
  [*机器学习*], [PyTorch、Burn；相关课程：CS229（机器学习）、CS231n（计算机视觉）],
  [*开发者认证*], [华为鲲鹏#certificate("kunpeng-hpc")[高性能计算开发者]、#certificate("kunpeng-app")[应用开发者]],
  [*语言能力*], [普通话（母语）、粤语（流利）；托福 97 分（阅读 25、听力 29、口语 23、写作 20）],
)
