# 忠实发行合成

常规一键构建使用仓库根目录的 `build.ps1`，不使用旧发行 PDF。以下是需要保全旧发行每个 PDF 页面对象时才用的同源发行流程。

1. 从 [v1.0.0 Release](https://github.com/ai-npee/data-structures-yan-weimin/releases/tag/v1.0.0) 下载未带信息页的原版 PDF，保存为 `old-version.pdf`；校验 SHA-256 为 `3e2011f46807d81ef2a49dcefeb4e671ac67bc549a0e06387689bdcd5d811752`。不要以 v1.0.1 作为输入，否则会把既有信息页保留两次。
2. 安装 `project-info/requirements.txt` 的 Python 依赖。进入 `project-info`，用 `xelatex -no-shell-escape -halt-on-error book-info.tex` 编译两遍。
3. 确认要写一个不存在的新路径，然后在原外封后的物理第 2 页插入同一页；原真实封底仍最后。

~~~powershell
python .\insert-one-page.py --input .\old-version.pdf --sheet .\book-info.pdf --output .\new-version.pdf --input-sha 3e2011f46807d81ef2a49dcefeb4e671ac67bc549a0e06387689bdcd5d811752 --info-physical 2
~~~

最终只有一张信息页，保持所有原页对象、原页签和跳转。不同编译元数据可能让复建 PDF 的字节不同；验证发布成品以 Release 中的 `SHA256SUMS.txt` 为准。
