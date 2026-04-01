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
