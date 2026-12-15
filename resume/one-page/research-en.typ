// Layout adapted from tzx/NNJR. License below.
// Edit the résumé content starting at #header; the layout is shared across entries.

#let resume(body) = {
  set page(paper: "us-letter", margin: (x: 0.75in, y: 0.5in))
  set text(font: "New Computer Modern", size: 11pt)
  set par(justify: true, leading: 0.4em, spacing: 5pt)
  set block(spacing: 0pt)
  set list(body-indent: 9pt, spacing: 5pt)
  show heading: set block(above: 0pt, below: 0pt)
  show heading: set text(size: 11pt, weight: "regular")
  show link: underline.with(offset: 1.5pt, stroke: 0.35pt + black)
  body
}

#let group-gap = 16pt

#let header(name, phone, email) = align(center, block[
  #set par(justify: false)
  #text(size: 22pt, name)

  Tel: #phone #h(8pt)· #h(8pt)Email: #link("mailto:" + email)[#email]
])

#let section(title, ..entries) = {
  v(group-gap)
  block(width: 100%)[
    #heading(title)
    #v(2.75pt)
    #block(width: 100%, height: 0.5pt, fill: black)
    #v(5.75pt)
    #pad(left: 1em, entries.pos().join(v(group-gap)))
  ]
}

#let entry(title, detail, date, body, location: none) = block(width: 100%)[
  #grid(
    columns: (3fr, 1fr),
    column-gutter: 5pt,
    if location == none { title } else { [#title #parbreak() #detail] },
    align(right, text(size: 10pt, style: "italic")[
      #date
      #if location != none [#parbreak() #location]
    ]),
  )
  #if location == none {
    v(5pt)
    detail
  }
  #v(10pt)
  #block(body)
]

#let latex = [L#h(-0.36em)#box(move(dy: -0.2em, text(size: 0.7em)[A]))#h(-0.15em)T#h(-0.1667em)#box(move(dy: 0.235em)[E])#h(-0.125em)X]

#set document(title: [Zhangyue Lei — Curriculum Vitae], author: "Zhangyue Lei")
#show: resume

#header("ZHANGYUE LEI", "(86) 159 1853 0509", "raymond.zy.lei@outlook.com")

#section(
  [EDUCATION],
  entry(
    [University of Science and Technology of China (USTC)],
    [B.Eng. in Computer Science, School of the Gifted Young College \
    Huaxia Talented Program in Computer Science (founded and led by Prof. Hong An; 60 students selected from 2116 students of the whole grade)],
    [September 2025 to present],
    location: [Hefei, Anhui, China],
    [Overall GPA: 3.74/4.30, 88.04/100; Major Ranking: 27/147

    Core Courses: Fundamentals of Systems Programming (95, Top 10), Linear Algebra (_B1_) (90, Top 15)],
  ),
  entry(
    [National University of Singapore (NUS), School of Computing],
    [Summer Workshop in Structure and Interpretation of Computer Programs],
    [May 2026 to July 2026],
    location: [Singapore],
    [Completed the workshop covering programming paradigms, computational thinking, functional programming, recursive problem-solving, and the mathematical foundations of computer science through the SICP curriculum.],
  ),
)

#section(
  [RESEARCH EXPERIENCE],
  entry(
    [1\. Topic: ViT Compression for Medical Image Classification],
    emph[RetinaMNIST Classification via Distillation-Guided Quantization],
    [April 2026],
    list(
      [Built a ViT-Small classifier for diabetic retinopathy grading on RetinaMNIST using knowledge distillation and GPTQ/AWQ low-bit quantization.],
      [Distilled a full-precision teacher into a quantized student, recovering accuracy under 4-bit compression with F1 above the baseline.],
      [Ranked among the leading teams in the 2nd China Algorithm Capability Competition National Final AI Track Model Lightweight Challenge.],
    ),
  ),
  entry(
    [2\. Topic: NexOS Agent-OS],
    emph[Agent-Native Kernel Extensions for a RISC-V Teaching OS],
    [March 2026 to August 2026],
    list(
      [Designed kernel Agents with capability identity, per-process Context, Tool Calls, and an event Loop for heartbeat, IPC, file events, and priority + aging.],
      [Won Second Prize in the National College Computer System Development Capability Competition.],
    ),
  ),
  entry(
    [3\. Topic: CS229 Deep Learning Assignments],
    emph[Dual-Framework Implementation in PyTorch (Python) and Burn (Rust)],
    [March 2026 to July 2026],
    list(
      [Implemented deep learning models in PyTorch (Python) and Burn (Rust), developing practical proficiency in both languages and frameworks.],
      [gained hands-on experience and explore the underlying principles of neural networks.],
    ),
  ),
)

#section(
  [AWARDS AND HONORS],
  list(
    [Second Prize, National College Computer System Development Capability Competition (Operating System Design, Functional Challenge Track), National Level, China, Summer 2026],
    [Second Prize, China Algorithm Capability Competition (Final Contest), 2nd Session, First-Year Undergraduate Division, National Level, China, Spring 2026],
    [Second Prize, China Algorithm Capability Competition (Regional Contest), 2nd Session, First-Year Undergraduate Division, National Level, China, Fall 2025],
    [First Prize, 41st Chinese Physics Olympiad, Provincial Level, China, Senior 2, 2024],
    [Third Prize, Chinese Mathematical Olympiad (Preliminary Round), China, Senior 2, 2024],
  ),
)

#section(
  [TECHNICAL STRENGTHS],
  [English Fluency: TOEFL iBT 97 (Reading 25, Listening 29, Speaking 23, Writing 20)

  Other Languages: Mandarin (native), Cantonese (fluent)

  Computer Skills: C/C++, Python, Rust, TypeScript, #latex

  Courses: CS229, Deep Learning; CS231n, Convolutional Neural Networks for Visual Recognition],
)

/*
NNJR — https://github.com/tzx/NNJR
Copyright Timmy Xiao

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the “Software”), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED “AS IS”, WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
*/
