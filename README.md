# 大模型技术深度解析 · 开卷参考讲义

[下载完整讲义（35 页）](大模型技术深度解析-开卷参考讲义.pdf?raw=true) · [单独下载速查表（2 页）](大模型技术深度解析-全册速查表.pdf?raw=true)

A4 黑白单面版。前两页按关键词、课堂作业和相近问题查找，正文按八讲连续排版，含 39 个小节、16 组课堂题和 5 道补充例题。速查表与全册前两页相同，适合另印一份放在手边。

| 讲次 | 内容 | 页码 |
| --- | --- | --- |
| 一 | Transformer、模型架构、MoE 与 Mamba | 3–7 |
| 二 | 对齐、微调与训练实践 | 7–11 |
| 三 | 幻觉、检索增强与知识编辑 | 11–16 |
| 四 | 持续学习与自我改进 | 16–21 |
| 五 | 伦理、安全与治理 | 21–25 |
| 六 | 多模态大模型 | 25–29 |
| 七 | 智能体、记忆与规划 | 29–32 |
| 八 | 生成内容识别与溯源 | 32–35 |

## 版面预览

| 关键词索引 | 奖学金初筛与群体公平 |
| --- | --- |
| ![关键词与题目索引](assets/preview.png) | ![混淆矩阵、指标计算与参考答案](assets/example.png) |

## 编译

使用 Typst 0.15，中文字体为 Noto Serif CJK SC 和 Noto Sans CJK SC。Windows 下运行 `build.bat`，也可在仓库根目录执行：

```bash
typst compile --root 全册 --input detail=1 全册/book/main.typ 大模型技术深度解析-开卷参考讲义.pdf
typst compile --root 全册 --input detail=1 --pages 1-2 全册/book/main.typ 大模型技术深度解析-全册速查表.pdf
```

第一讲在 `全册/book/chapter.typ` 和 `全册/book/rest.typ`，第二至八讲按讲次编号。修改章节后重新编译，索引页码随正文更新。

## [2026 年课程打印资料](https://github.com/Huoyuuu/2026-llm-exam-solutions/blob/main/COURSES.md)

| 课程仓库 | 内容 | PDF 下载 |
| --- | --- | --- |
| [大模型技术深度解析](https://github.com/Huoyuuu/2026-llm-exam-solutions) | 八讲原理、推导、课堂作业与参考答案 | [讲义 · 35 页](https://github.com/Huoyuuu/2026-llm-exam-solutions/blob/main/大模型技术深度解析-开卷参考讲义.pdf?raw=true) · [速查表 · 2 页](https://github.com/Huoyuuu/2026-llm-exam-solutions/blob/main/大模型技术深度解析-全册速查表.pdf?raw=true) |
| [高性能计算机体系结构](https://github.com/Huoyuuu/2026-computer-architecture-exam-solutions) | 14 套试卷，含流水线、分支预测与 Cache 一致性 | [开卷黑白版 · 77 页](https://github.com/Huoyuuu/2026-computer-architecture-exam-solutions/blob/main/解析版/高性能计算机体系结构_历年真题详解_开卷黑白版.pdf?raw=true) |
| [分布式数据库系统](https://github.com/Huoyuuu/2026-distributed-database-exam-solutions) | 分片、查询优化、事务与恢复 | [参考解析 · 29 页](https://github.com/Huoyuuu/2026-distributed-database-exam-solutions/blob/master/分布式数据库_往年试题参考解析.pdf?raw=true) |
| [最优化方法](https://github.com/Huoyuuu/2026-optimization-exam-solutions) | 2009–2025 年期末题与预测题 | [分专题 · 51 页](https://github.com/Huoyuuu/2026-optimization-exam-solutions/blob/main/打印版/最优化方法_往年试题_参考解析_打印版.pdf?raw=true) · [按年份 · 39 页](https://github.com/Huoyuuu/2026-optimization-exam-solutions/blob/main/打印版/最优化方法_往年试题_按年解答_打印版.pdf?raw=true) |
