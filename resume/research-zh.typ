#import "research-en.typ": resume, header, section, entry, latex

#let name = "雷章越"
#set document(title: name + " — 科研简历", author: name)
#show: resume
#let latin = (name: "New Computer Modern", covers: "latin-in-cjk")
#set text(
  lang: "zh",
  region: "CN",
  font: (latin, "Noto Serif SC"),
  size: 10.5pt,
)
#show heading: set text(font: "Noto Sans SC", weight: 600, tracking: 0.06em)
#show strong: set text(weight: 600)
#show emph: set text(font: (latin, "KaiTi", "Noto Serif SC"))

#header(text(weight: 650, tracking: 0.12em, name), "(86) 159 1853 0509", "raymond.zy.lei@outlook.com")

#section(
  [教育背景],
  entry(
    [*中国科学技术大学（USTC）*],
    [少年班学院，计算机科学与技术专业（本科在读）\
    华夏计算机科技英才班（由安虹教授创办并负责，从全校同年级 2,116 名学生中选拔 60 人）\
    2026 年起在管理学院辅修金融学],
    [2025 年 9 月至今],
    location: [中国安徽省合肥市],
    [综合绩点：3.74/4.30，平均分：88.04/100；专业排名：27/147

    核心课程：系统程序设计基础（95 分，前 10 名）、线性代数 _B1_（90 分，前 15 名）],
  ),
  entry(
    [*新加坡国立大学（NUS）计算学院*],
    [《计算机程序的构造和解释》（SICP）暑期研习班],
    [2026 年 5 月至 7 月],
    location: [新加坡],
    [完成 SICP 暑期研习课程，系统学习编程范式与计算思维，重点研习函数式编程、递归求解以及计算机科学的数学基础。],
  ),
)

#section(
  [科研经历],
  entry(
    [*1\. 课题：面向医学图像分类的 ViT 模型压缩*],
    emph[基于蒸馏引导量化的 RetinaMNIST 图像分类],
    [2026 年 4 月],
    list(
      [针对糖尿病视网膜病变分级任务，在 RetinaMNIST 数据集上训练 #box[ViT-Small] 分类器，结合知识蒸馏与 GPTQ、AWQ 低比特量化进行模型压缩。],
      [使用全精度教师模型指导量化学生模型训练，弥补量化造成的精度损失。在 #box[4 比特]量化下，学生模型的 F1 分数高于基线。],
      [团队在第二届 CCF 算法能力大赛全国决赛 AI 赛道的模型轻量化挑战中位居前列。],
    ),
  ),
  entry(
    [*2\. 课题：NexOS Agent-OS*],
    emph[面向 RISC-V 教学操作系统的智能体原生内核扩展],
    [2026 年 3 月至 8 月],
    list(
      [设计内核级智能体抽象，提供基于能力的身份标识、进程独立上下文和结构化工具调用。通过事件循环处理心跳、进程间通信和文件事件，结合优先级与老化机制调度任务。],
      [为 AgentFS 实现语义属性、索引与批量元数据操作。在 20 次 QEMU 启动中完成 10 组 AB/BA 对照实验，元数据操作开销降低 74.9%。],
      [搭建四角色 ReproLab 实验流程，用 SHA-256 校验实验记录。AgentOS 的索引速度达到应用层方案的 16.2 倍。项目获全国大学生计算机系统能力大赛全国二等奖。],
    ),
  ),
  entry(
    [*3\. 课题：CS229 深度学习课程作业*],
    emph[基于 PyTorch（Python）和 Burn（Rust）的双框架实现],
    [2026 年 3 月至 7 月],
    list(
      [分别用 Python 和 Rust 实现同一神经网络，完成模型训练与评估。],
      [对比两个框架在模型定义、训练循环和评估流程上的差异，理解神经网络的工作原理。],
    ),
  ),
)

#section(
  [奖项与荣誉],
  list(
    [全国大学生计算机系统能力大赛（操作系统设计赛功能挑战赛道）全国二等奖，2026 年夏],
    [第二届 CCF 算法能力大赛全国决赛（本科一年级组）银奖（二等奖），2026 年春],
    [第二届 CCF 算法能力大赛区域赛（本科一年级组）二等奖，2025 年秋],
    [中国科大少年班学院 × 深度机智物理智能开放黑客松团队第二名，2026 年 12 月],
    [第 41 届全国中学生物理竞赛省一等奖，高二，2024 年],
    [全国中学生数学竞赛初赛三等奖，高二，2024 年],
  ),
)

#section(
  [专业技能],
  [英语水平：TOEFL iBT 97 分（阅读 25、听力 29、口语 23、写作 20）

  其他语言：普通话（母语）、粤语（流利）

  计算机技能：C/C++、Python、Rust、TypeScript、PyTorch、Burn、#latex

  相关课程：CS229（深度学习部分）、CS231n（面向视觉识别的卷积神经网络）],
)

/*
NNJR — https://github.com/tzx/NNJR
Copyright Timmy Xiao

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the “Software”), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED “AS IS”, WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
*/
