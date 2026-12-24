# 《数据结构（C语言版·第2版）》LaTeX 重建

> **最新修正版 [v1.0.3](https://github.com/ai-npee/data-structures-yan-weimin/releases/tag/v1.0.3)**：已更正信息页 QQ 群邀请链接及二维码，其他内容保持原样。旧 Release 保留。

原书作者：严蔚敏、李冬梅、吴伟民。

这是可编辑的排版重建工程，不是出版社制作的电子版。

## 下载与编译

- [本版 PDF（v1.0.3，282 页）](https://github.com/ai-npee/data-structures-yan-weimin/releases/tag/v1.0.3)
- [历史版本：信息页在卷末（v1.0.1，282 页）](https://github.com/ai-npee/data-structures-yan-weimin/releases/tag/v1.0.1)
- [历史版本：未加信息页（v1.0.0，281 页）](https://github.com/ai-npee/data-structures-yan-weimin/releases/tag/v1.0.0)

Windows 安装 TeX Live（含 XeLaTeX、fontspec、xeCJK、Fandol、TikZ、hyperref、xurl）和 Python 3.11 或更新版本。正文随仓所带字体及其许可不变。信息页优先使用可用的宋体、黑体，缺少系统字体时回退到 TeX Live 的 Fandol。

~~~powershell
python -m pip install -r .\project-info\requirements.txt
.\build.ps1 -OutputDirectory .\dist-local
~~~

build.ps1 先把 [main.tex](main.tex) 从可编辑 LaTeX 编译三遍，再编译 [project-info/book-info.tex](project-info/book-info.tex) 并把那一张附到本次刚编好的正文中。**普通源码构建不需要下载旧版 PDF。** 如果省略 -OutputDirectory，输出写到 dist/；要保留已下载的发行 PDF，请另用上面的 dist-local/。

## v1.0.2 的信息页

已批准的“开源信息与交流”页从卷末移至原外封之后（PDF 物理第 2 页），总页数仍为 282。原内封和其他前置页的先后不变，卷末不再重复放信息页，原真实封底仍最后。 信息页的开源链接、QQ群号及矢量二维码不改。

正式发行 PDF 以 v1.0.0 的 281 页 PDF 为底稿，仅增量插入一页，原页内容、图、可选文字、页面尺寸、PDF 页签、书签和链接的真实目标保留。默认构建从项目 LaTeX 重新排版整书，卷前纳入同一页，不依赖旧发行 PDF；校样和正式发行文件的构建元数据可能使 SHA-256 不同。

## 内容与版式

范围：新版物理 282 页：封面、扉页、版权页、前言、目录、八章正文、参考文献、开源信息与交流和封底。
原书印刷正文及参考文献第 1–272 页，印刷页码与原书对齐。
封面只保留了扫描原件的一块插画裁片。没有整页扫描贴图；正文及图表由文本和矢量重新制作。 封面、封底商标为矢量近似，扫描页上的外加贴纸不作内容复刻。
内容按提供的版本转写；保留原书中的拼写和代码，不是更正后的代码例程。


## 字体许可

fonts/ 中保留第三方字体的原许可证。LaTeX 发行版自带的数学字体、Latin Modern 和 Fandol 由 TeX Live 提供；不随包复制商业系统字体。

## 权利说明

本项目有权授权的原创排版代码、样式、编译脚本和说明文档采用 MIT 协议，见 LICENSE。MIT 不涵盖原教材文字、题目、图表、封面、商标及由此重排的 PDF 中的原教材内容。第三方字体按 fonts/ 内各自的许可证分发。
