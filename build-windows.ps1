# Run from a terminal with MinGW-w64, Ninja, CMake and Git on PATH.
$ErrorActionPreference = 'Stop'
$prefix = Join-Path $env:LOCALAPPDATA 'Programs\Neovim'
$src = Join-Path $env:TEMP ("neovim-src-" + [guid]::NewGuid().ToString("N"))
function Invoke-BuildStep {
  $program, $rest = $args
  & $program @rest
  if ($LASTEXITCODE) { throw "$program failed ($LASTEXITCODE)" }
}
foreach ($tool in 'gcc','mingw32-make','ninja','cmake','git') { Get-Command $tool | Out-Null }
Invoke-BuildStep git clone --branch v0.13.0 --depth 1 https://github.com/neovim/neovim.git $src
if ((git -C $src rev-parse HEAD) -ne '16d7f0183c8213197910de9c444f7e918d30cf30') { throw 'Unexpected source revision' }
$iconv = (Resolve-Path (gcc '-print-file-name=libiconv.a')).Path
$include = Join-Path (Split-Path (Split-Path $iconv)) 'include'
if (!(Test-Path "$include\iconv.h")) { throw 'MinGW libiconv required' }
Push-Location $src
try {
  Invoke-BuildStep cmake -S cmake.deps -B .deps -G Ninja -DCMAKE_BUILD_TYPE=Release
  Invoke-BuildStep cmake --build .deps -j6
  Invoke-BuildStep cmake -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DENABLE_LIBINTL=OFF "-DICONV_INCLUDE_DIR=$include" "-DICONV_LIBRARY=$iconv" "-DCMAKE_INSTALL_PREFIX=$prefix"
  Invoke-BuildStep cmake --build build -j8
  Invoke-BuildStep cmake --install build
  & "$prefix\bin\nvim.exe" --version
} finally {
  Pop-Location
}
