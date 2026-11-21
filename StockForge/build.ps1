$msbuild = Get-ChildItem "C:\Program Files\Microsoft Visual Studio" -Recurse -Filter "MSBuild.exe" -ErrorAction SilentlyContinue | Select-Object -First 1 -ExpandProperty FullName
if (-not $msbuild) {
    $msbuild = Get-ChildItem "C:\Program Files (x86)\Microsoft Visual Studio" -Recurse -Filter "MSBuild.exe" -ErrorAction SilentlyContinue | Select-Object -First 1 -ExpandProperty FullName
}
Write-Host "Found MSBuild at: $msbuild"
if ($msbuild) {
    & $msbuild "d:\.net Project\StockForge\StockForge.sln" /t:Build /p:Configuration=Debug
} else {
    Write-Host "MSBuild.exe not found."
}
