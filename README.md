# 《数据结构（C语言版·第2版）》LaTeX 重建

原书作者：严蔚敏、李冬梅、吴伟民。

这是可编辑的排版重建工程，不是出版社制作的电子版。

## 下载与编译

- [本版 PDF（v1.0.1，282 页）](https://github.com/ai-npee/data-structures-yan-weimin/releases/tag/v1.0.1)
- [保留的上一版（v1.0.0，281 页）](https://github.com/ai-npee/data-structures-yan-weimin/releases/tag/v1.0.0)

Windows 安装 TeX Live（含 XeLaTeX、fontspec、xeCJK、Fandol、TikZ、hyperref、xurl）和 Python 3.11 或更新版本。正文随仓所带字体及其许可不变。信息页优先使用可用的宋体、黑体，缺少系统字体时回退到 TeX Live 的 Fandol。

~~~powershell
python -m pip install -r .\project-info\requirements.txt
.\build.ps1 -OutputDirectory .\dist-local
~~~

build.ps1 先把 [main.tex](main.tex) 从可编辑 LaTeX 编译三遍，再编译 [project-info/book-info.tex](project-info/book-info.tex) 并把那一张附到本次刚编好的正文中。**普通源码构建不需要下载旧版 PDF。** 如果省略 -OutputDirectory，输出写到 dist/；要保留已下载的发行 PDF，请另用上面的 dist-local/。

## v1.0.1 的新增页

只在原书封底前加入一张「开源信息与交流」（新版物理第 281 页）；蓝色链接指向本项目，QQ群号与入群网址在矢量二维码下方，二维码和文字链接均可点击。公开发行附件以核准的上一版 PDF 逐字节为前缀，仅追加新页及必需页树／页签记录。原有页的内容、书签及原印页码不变。Windows 空目录三遍复编与上一版的 281/281 原页在 96 dpi 下像素一致；本次默认构建的正文与旧源码复编逐页一致。完整复编仍可能因 PDF 元数据或其他环境产生不同的字节；请勿用重编文件的散列校验发行附件。

精确凭据见 [PDF-SHA256.txt](PDF-SHA256.txt)；发行增量拼页步骤另见 [project-info/release-recipe.md](project-info/release-recipe.md)。整册 PDF、dist/ 和中间成果不进入 Git。

## 内容与版式

范围：新版物理 282 页：封面、扉页、版权页、前言、目录、八章正文、参考文献、开源信息与交流和封底。
原书印刷正文及参考文献第 1–272 页，印刷页码与原书对齐。
封面只保留了扫描原件的一块插画裁片。没有整页扫描贴图；正文及图表由文本和矢量重新制作。 封面、封底商标为矢量近似，扫描页上的外加贴纸不作内容复刻。
内容按提供的版本转写；保留原书中的拼写和代码，不是更正后的代码例程。


## 字体许可

fonts/ 中保留第三方字体的原许可证。LaTeX 发行版自带的数学字体、Latin Modern 和 Fandol 由 TeX Live 提供；不随包复制商业系统字体。

## 权利说明

本项目有权授权的原创排版代码、样式、编译脚本和说明文档采用 MIT 协议，见 LICENSE。MIT 不涵盖原教材文字、题目、图表、封面、商标及由此重排的 PDF 中的原教材内容。第三方字体按 fonts/ 内各自的许可证分发。
