$ErrorActionPreference = 'Stop'
$Root = $PSScriptRoot
$Source = Join-Path $Root '.'
$Out = Join-Path $Root 'build'
$Dist = Join-Path $Root 'dist'
$null = Get-Command xelatex -ErrorAction Stop
New-Item -ItemType Directory -Path $Out,$Dist -Force | Out-Null
Push-Location -LiteralPath $Source
try {
    for ($Pass = 1; $Pass -le 3; $Pass++) {
        & xelatex -no-shell-escape -recorder -halt-on-error -file-line-error -interaction=nonstopmode "-output-directory=$Out" main.tex *> (Join-Path $Out "pass-$Pass.txt")
        if ($LASTEXITCODE -ne 0) {
            Get-Content -LiteralPath (Join-Path $Out "pass-$Pass.txt") -Tail 35
            throw "XeLaTeX pass $Pass failed ($LASTEXITCODE)."
        }
    }
    Copy-Item -LiteralPath (Join-Path $Out 'main.pdf') -Destination (Join-Path $Dist '数据结构（C语言版·第2版）.pdf')
    Get-Item -LiteralPath (Join-Path $Dist '数据结构（C语言版·第2版）.pdf')
} finally {
    Pop-Location
}
