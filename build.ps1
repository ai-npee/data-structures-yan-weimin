
[CmdletBinding()]
param([string]$OutputDirectory='')
$ErrorActionPreference='Stop'
[Console]::OutputEncoding=[Text.UTF8Encoding]::new($false)
$root=$PSScriptRoot
$source=Join-Path $root '.'
$info=Join-Path $root 'project-info'
if(!$OutputDirectory){$dist=Join-Path $root 'dist'}else{$dist=$ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($OutputDirectory)}
$run=Join-Path (Join-Path $root 'build') ('book-'+[Guid]::NewGuid().ToString('N'))
$bodyBuild=Join-Path $run 'body'
$infoBuild=Join-Path $run 'info'
$exe=(Get-Command xelatex -CommandType Application -ErrorAction Stop | Select-Object -First 1).Source
$python=(Get-Command python -CommandType Application -ErrorAction Stop | Select-Object -First 1).Source
$oldEncoding=$env:PYTHONUTF8
try {
    $env:PYTHONUTF8='1'
    & $python -c "import fitz; import pypdf"
    if($LASTEXITCODE){throw 'Install the independent insert dependencies: python -m pip install -r project-info/requirements.txt'}
    [void][IO.Directory]::CreateDirectory($bodyBuild)
    [void][IO.Directory]::CreateDirectory($infoBuild)
    Push-Location -LiteralPath $source
    try {
        for ($pass=1;$pass -le 3;$pass++){
            $log=Join-Path $bodyBuild ("pass-$pass.txt")
            & $exe -no-shell-escape -recorder -halt-on-error -file-line-error -interaction=nonstopmode "-output-directory=$bodyBuild" main.tex *> $log
            if($LASTEXITCODE){Get-Content -LiteralPath $log -Tail 35;throw "正文 XeLaTeX 第 $pass 遍失败。"}
        }
    }finally{Pop-Location}
    Push-Location -LiteralPath $info
    try {
        for ($pass=1;$pass -le 2;$pass++){
            $log=Join-Path $infoBuild ("pass-$pass.txt")
            & $exe -no-shell-escape -recorder -halt-on-error -file-line-error -interaction=nonstopmode "-output-directory=$infoBuild" book-info.tex *> $log
            if($LASTEXITCODE){Get-Content -LiteralPath $log -Tail 25;throw "信息页 XeLaTeX 第 $pass 遍失败。"}
        }
    }finally{Pop-Location}
    $main=Join-Path $bodyBuild 'main.pdf'
    $leaf=Join-Path $infoBuild 'book-info.pdf'
    $final=Join-Path $run 'merged.pdf'
    $hash=(Get-FileHash -LiteralPath $main -Algorithm SHA256).Hash.ToLowerInvariant()
    & $python (Join-Path $info 'insert-one-page.py') --input $main --sheet $leaf --output $final --input-sha $hash --position 'before-final' |
        Tee-Object -FilePath (Join-Path $run 'insertion.json')
    if($LASTEXITCODE -or !(Test-Path -LiteralPath $final -PathType Leaf)){throw '书末拼页未通过，未覆盖原输出。'}
    [void][IO.Directory]::CreateDirectory($dist)
    $dst=Join-Path $dist '数据结构（C语言版·第2版）.pdf'
    Copy-Item -LiteralPath $final -Destination $dst
    Get-Item -LiteralPath $dst
}finally{$env:PYTHONUTF8=$oldEncoding}
