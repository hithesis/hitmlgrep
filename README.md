# 哈尔滨工业大学研究生《机器学习理论与算法》课程实验报告 LaTeX 模板

[![实验报告样张：封面、正文与公式、拟合曲线及参考文献](figures/preview.png)](main.pdf)

- [完整样张（PDF）](main.pdf)
- [使用手册（PDF）](hitmlgrep.pdf)
- [示例源码](main.tex)

## 编译

### 本地编译

请在安装 TeX Live 2026 的环境中进入项目根目录，执行以下命令即可编译示例文档：

```sh
latexmk main.tex
```

默认配置调用 XeLaTeX 与 BibTeX 生成 `main.pdf`；若您希望切换至 LuaLaTeX 与 CSL（`citation-style-language`）后端，运行 `latexmk -lualatex main.tex` 即可。在 VS Code 中编辑时，也可直接选用项目预设的 LaTeX Workshop 编译配方（`latexmk (XeLaTeX)` 或 `latexmk (LuaLaTeX)`）。

### 在线编译

若您倾向于在线编辑，可从 [Releases](https://github.com/hithesis/hitmlgrep/releases/latest) 下载 `hitmlgrep.zip` 并上传至 Overleaf、TeXPage 等平台，随后在项目设置中将主文件指定为 `main.tex`，TeX Live 版本建议设为 2026 或尽可能新的版本，并按需选择 XeLaTeX 或 LuaLaTeX 作为编译器。由于两种编译链路生成的参考文献辅助文件互不兼容，中途切换编译器后请从头重新编译以清除旧辅助文件。

## 模板源码

使用手册与文档类的源码均维护在 [`hitmlgrep.dtx`](hitmlgrep.dtx) 中。
