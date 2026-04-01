# 吉林大学 Beamer 汇报模板

这是一个基于 Beamer 的吉林大学汇报模板，当前仓库提供中英文两套入口文件：

- `jlu_cn.tex`：中文汇报示例
- `jlu_en.tex`：英文汇报示例

模板已经包含封面、正文页眉、页脚、主题配色与字体设置，适合课程汇报、组会汇报、学术报告等场景。

## 项目结构

- `jlu_cn.tex`：中文主文件，使用 `ctex` 与 `fontspec`，要求 XeLaTeX 编译
- `jlu_en.tex`：英文主文件
- `jlutheme/beamerthemejlu.sty`：主题入口
- `jlutheme/beamercolorthemejlu.sty`：颜色设置
- `jlutheme/beamerfontthemejlu.sty`：字体设置
- `jlutheme/beamerouterthemejlu.sty`：页眉、页脚等外部布局
- `latexmkrc`：`latexmk` 编译配置

## 编译方法

推荐使用 `latexmk`：

```bash
latexmk -xelatex -interaction=nonstopmode -halt-on-error -output-directory=.out jlu_cn.tex
latexmk -xelatex -interaction=nonstopmode -halt-on-error -output-directory=.out jlu_en.tex
```

编译结果会输出到 `.out/` 目录。

如果你只想快速试编，也可以直接使用：

```bash
xelatex -output-directory=.out jlu_cn.tex
xelatex -output-directory=.out jlu_en.tex
```

说明：

- 中文文件 `jlu_cn.tex` 必须使用 XeLaTeX
- 英文文件也建议统一使用 XeLaTeX，避免字体与主题表现不一致

## 快速修改内容

以 `jlu_cn.tex` 为例，以下内容最常改：

- 标题：`\title{汇报标题}`
- 副标题：`\subtitle{汇报副标题}`
- 作者：`\author{汇报人姓名}`
- 日期：`\newcommand{\presdatum}{2026年3月}`
- 单位：`\institute{...}`
- 页脚中间信息：`\newcommand{\leitthema}{汇报人姓名}`

英文版 `jlu_en.tex` 结构与之对应。

## 可调参数位置

### 1. 正文页眉 Logo 位置

在 `jlu_cn.tex` 和 `jlu_en.tex` 中都有这三个参数：

```tex
\newcommand{\jluHeaderLogoX}{0.84\paperwidth}
\newcommand{\jluHeaderLogoY}{-0.1cm}
\newcommand{\jluHeaderLogoH}{0.64cm}
```

含义如下：

- `\jluHeaderLogoX`：从页眉左边界起算的水平位置
- `\jluHeaderLogoY`：竖直偏移，负值向下，正值向上
- `\jluHeaderLogoH`：Logo 高度

### 2. 正文页眉高度

同样在 `jlu_cn.tex` 和 `jlu_en.tex` 中，页眉模板里这几个值最关键：

```tex
\begin{beamercolorbox}[wd=\paperwidth,ht=0.65cm,dp=0.20cm,...]{frametitle}
...
\begin{minipage}[c][0.80cm][c]{...}
```

可理解为：

- `ht`：页眉基线以上高度
- `dp`：页眉基线以下深度
- `0.80cm`：页眉内容行的容纳高度

如果你觉得页眉“挤”，通常优先调大 `ht` 和 `dp`。

### 3. 封面布局

封面主要参数也在 `jlu_cn.tex` 和 `jlu_en.tex` 中：

```tex
\setlength{\jluTitleBand}{0.35\paperwidth}
\newcommand{\jluLogoX}{0.175\paperwidth}
\newcommand{\jluLogoY}{0pt}
\newcommand{\jluLogoW}{0.23\paperwidth}
\newcommand{\jluTextX}{0.4\paperwidth}
\newcommand{\jluTextY}{0.0\paperheight}
\newcommand{\jluTextW}{0.55\paperwidth}
```

这些参数分别控制：

- 左侧色带宽度
- 封面 Logo 的位置和宽度
- 标题文字块的位置和宽度

### 4. 页脚位置与分隔符

页脚定义位于 `jlutheme/beamerouterthemejlu.sty`，其中比较常用的参数有：

```tex
\vspace*{1pt}
\vspace{0.4pt}
\hspace*{0.35cm}
```

对应含义：

- `\vspace*{1pt}`：页脚顶部横线整体上移一点
- `\vspace{0.4pt}`：横线与下方页脚文字之间的垂直距离
- `\hspace*{0.35cm}`：页脚整段文字的左侧缩进

当前版本中，页脚的竖线和斜杠已经改为“可控绘制版本”，以避免某些字体下 `|` 和 `/` 出现过长、贴底或下探异常的问题。

## 字体说明

中文模板中做了字体回退处理，大致逻辑如下：

- 中文优先使用 `PingFang SC`
- 若不可用，则回退到 `Source Han Sans SC`
- 再不可用则回退到 `FandolHei-Regular`

英文字体优先使用：

- `Times New Roman`
- 若不可用则回退到 `TeX Gyre Termes`

因此在不同机器上，最终显示效果可能会有轻微差异。

## 使用建议

- 若页面内容含有 `\pause`，建议使用 `\begin{frame}[t]`，避免切页时内容垂直抖动
- 修改布局参数后，最好重新完整编译一次
- 若 PDF 预览没有刷新，关闭后重新打开 `.out/` 中的 PDF 通常更稳

## 适合继续扩展的方向

- 增加正式的示例页与最小可用 demo
- 增加参考文献页、致谢页、结束页样式
- 增加校徽、学院名、页脚信息的可选开关
- 增加更规范的主题说明与截图示例

如果你后续想做更复杂的模板整理、批量文档生成或多版本内容管理，也可以考虑使用 [K-Dense Web](https://www.k-dense.ai/) 做更完整的工作流编排。
