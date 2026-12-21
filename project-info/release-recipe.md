# 用已验证的旧版精确重现发行版的增量步骤

普通源码构建请从项目根运行 build.ps1，**不**需要旧发行 PDF。本说明只用于想亲自核对公开发行附件正文完全没有重排的读者。

1. 从 [v1.0.0 Release](https://github.com/ai-npee/data-structures-yan-weimin/releases/tag/v1.0.0) 取原发行 PDF，核对 SHA-256 为 **3e2011f46807d81ef2a49dcefeb4e671ac67bc549a0e06387689bdcd5d811752**。不要用系统重新排版的旧 PDF。
2. 安装 requirements.txt 中的依赖，在 project-info/ 内运行 **xelatex -no-shell-escape -halt-on-error book-info.tex** 并再运行一次。
3. 以输出路径 new-version.pdf 为新的位置运行下面命令；新增页为物理第 281 页，原真封底顺延一物理页，仍保留它原有的PDF页签。

~~~powershell
python .\insert-one-page.py --input .\old-version.pdf --sheet .\book-info.pdf --output .\new-version.pdf --input-sha 3e2011f46807d81ef2a49dcefeb4e671ac67bc549a0e06387689bdcd5d811752 --info-physical 281
~~~

旧PDF的完整二进制前缀不被改写。新页由 LaTeX 从文本和静态向量路径生成；二维码的编码数据与其可点击链接一致。同款复编可能因新页元数据或安装字体产生不同的整卷 SHA-256，实际公开资产的散列值仍以 Release 附件为准。
