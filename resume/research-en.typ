#import "research-layout.typ": cv, entry, rows, certificate, github
#show: cv.with("Zhangyue Lei", "en")

= RESEARCH INTERESTS

I study how operating systems can support efficient file access and event handling for AI agents, and how to preserve classification performance when quantizing vision models. I am particularly interested in controlled experiments and reproducible evaluation.

= EDUCATION

#entry([University of Science and Technology of China (USTC)], [Sep 2025 – Present · Hefei, China])[
  B.Eng. in Computer Science, School of the Gifted Young College. Selected for the Huaxia Honors Program in Computer Science, founded by Prof. Hong An (60 students from a cohort of 2,116).

  *GPA:* 3.74/4.30 #h(12pt) *Average:* 88.04/100 #h(12pt) *Rank in major:* 27/147

  Core courses: Fundamentals of Systems Programming (95, top 10), Linear Algebra B1 (90, top 15).
]

#entry([Minor in Finance, School of Management, USTC], [2026 – Present · Hefei, China])[
  Studying microeconomics, corporate finance, and financial econometrics, with an interest in computational methods for quantitative trading and financial technology.
]

#entry([National University of Singapore (NUS), School of Computing], [May – Jul 2026 · Singapore])[
  Completed the #certificate("nus-sicp")[Structure and Interpretation of Computer Programs (SICP)] summer workshop on programming paradigms, functional programming, recursion, and their mathematical foundations.
]

= RESEARCH EXPERIENCE

#entry([NexOS Agent-OS: Kernel Support for AI Agents], [Mar – Aug 2026])[
  _Which agent operations benefit from direct kernel support in a RISC-V teaching OS?_

  - Designed a kernel abstraction for agents with capability-based identities, per-process context, and structured tool calls. Built an event loop for heartbeats, interprocess communication, and file events, with priority scheduling and aging.
  - Extended AgentFS with semantic attributes, indexing, and batched metadata operations. In 10 paired AB/BA trials across 20 QEMU boots, metadata overhead fell by *74.9%* with no failed runs.
  - Built ReproLab, a four-role workflow linking records to artifacts via SHA-256 hashes. The AgentOS indexing path ran *16.2×* as fast as the application-level alternative.
  - Implemented a virtio-serial proxy so agents in the guest OS could call a large language model.
]

#entry([Compressing Vision Transformers for Medical Image Classification], [Apr 2026])[
  _Can knowledge distillation recover accuracy lost to low-bit quantization in diabetic retinopathy grading?_

  - Trained #box[ViT-Small] on RetinaMNIST and quantized the classifier with GPTQ and AWQ.
  - Distilled a full-precision teacher into a 4-bit student whose *F1 score exceeded the baseline*.
  - Ranked among the leading teams in the model compression challenge on the AI track at the national final of the 2nd CCF China Algorithm Capability Competition.
]

#pagebreak()

= COURSEWORK AND SOFTWARE PROJECTS

#entry([CS229 Deep Learning Assignments · #link(github + "/learn-ml")[Code]], [Mar – Jul 2026])[
  - Trained a ten-class PyTorch model on FashionMNIST using a multilayer perceptron, cross-entropy loss, and stochastic gradient descent. Recorded test accuracy and mean loss after each epoch.
  - Implemented a convolutional network’s forward pass in Rust with Burn, using two convolutional layers, adaptive average pooling, and dropout. Initialized the ten-class model on WGPU.
]

#entry([class-arrange: Course Scheduling at USTC], [#link(github + "/class-arrange")[Source] · #link("https://class-arrange.raymondzylei.me/")[Live demo]])[
  - Built a Python pipeline to combine course offerings, degree requirements, and course ratings into per-semester datasets. Students can filter classes, inspect conflicts, and share schedules by URL.
  - Enumerated section combinations in a Web Worker. Precomputed meeting intervals and updated conflict counts incrementally rather than rescanning the timetable after every change.
  - Used a bounded max-heap to retain the best schedules. Ranked candidates by blocked times, ordinary conflicts, and preferences for campus travel, early classes, and free half-days.
]

#entry([Async Python Libraries for USTC Campus Services], [#link("https://pypi.org/project/ustc-sdk/")[ustc-sdk] · #link("https://pypi.org/project/ustc-tools/")[ustc-tools]])[
  - Published separate PyPI packages for asynchronous clients and higher-level workflows. Isolated sessions by user and supported activity search, study room bookings, and assignment submissions.
  - Detected activity changes using complete snapshots stored in memory or SQLite. Retained the last complete snapshot after interrupted reads to avoid reporting false cancellations.
  - Rechecked room availability before booking and verified uncertain writes against server records to avoid duplicate submissions.
]

= AWARDS AND HONORS

#rows(
  [Summer 2026], [#certificate("csdc-2026")[National Second Prize], National College Computer System Development Capability Competition, Operating System Design (Functional Challenge).],
  [Spring 2026], [#certificate("cacc-final")[Silver Medal (Second Prize)], 2nd CCF China Algorithm Capability Competition, National Final, First-Year Undergraduate Division.],
  [Fall 2025], [#certificate("cacc-regional")[Second Prize], 2nd CCF China Algorithm Capability Competition, Regional Contest, First-Year Undergraduate Division.],
  [Dec 2026], [#certificate("ustc-hackathon")[Second Place (team)], Physical AI Open Hackathon, USTC School of the Gifted Young College × Deepcybo.],
  [2024], [#certificate("cpho-2024")[Provincial First Prize], 41st Chinese Physics Olympiad.],
  [2024], [Third Prize, Chinese Mathematical Olympiad, Preliminary Round.],
)

= SKILLS AND LANGUAGES

#rows(
  [*Programming*], [C/C++, Python, Rust, TypeScript],
  [*Tools*], [PyTorch, Burn, QEMU, Git, Docker, React, SQLite, LaTeX],
  [*Coursework*], [CS229: Machine Learning; CS231n: Convolutional Networks for Visual Recognition],
  [*Certifications*], [Huawei Kunpeng Developer Certifications (entry level, Nov 2026):\
    #certificate("kunpeng-hpc")[High Performance Computing] and #certificate("kunpeng-app")[Application Development]],
  [*Languages*], [Mandarin (native), Cantonese (fluent)\
    TOEFL iBT 97 (Reading 25, Listening 29, Speaking 23, Writing 20)],
)
