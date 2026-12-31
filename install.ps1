$ErrorActionPreference = "Stop"
$target = Join-Path $PSScriptRoot 'nvim'
$dest = Join-Path $env:LOCALAPPDATA 'nvim'
foreach ($tool in 'git','curl.exe','tar.exe','tree-sitter','nvim','rg') {
    Get-Command $tool | Out-Null
}
if ((Get-Item -LiteralPath $dest -Force -ErrorAction SilentlyContinue).Target -ne $target) {
    if (Test-Path -LiteralPath $dest) {
        Move-Item -LiteralPath $dest -Destination "$dest.bak.$([DateTime]::Now.Ticks)"
    }
    New-Item -ItemType Junction -Path $dest -Target $target | Out-Null
}
foreach ($command in 'Lazy! restore','InstallParsers',"luafile $PSScriptRoot/tests/smoke.lua") {
    nvim --headless "+$command" +qa
    if ($LASTEXITCODE) { throw "Failed: $command" }
}
