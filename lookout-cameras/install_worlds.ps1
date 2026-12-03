$ErrorActionPreference = "Stop"
$src = Join-Path $env:APPDATA ".minecraft\datapacks\Lookout-Cameras-Java-Data-Pack.zip"
if (-not (Test-Path -LiteralPath $src)) { throw "Missing $src" }
$saves = Join-Path $env:APPDATA ".minecraft\saves"
Get-ChildItem -LiteralPath $saves -Directory | ForEach-Object {
    $dir = Join-Path $_.FullName "datapacks"
    if (-not (Test-Path -LiteralPath $dir)) {
        New-Item -ItemType Directory -Path $dir | Out-Null
    }
    $dest = Join-Path $dir "Lookout-Cameras-Java-Data-Pack.zip"
    if (Test-Path -LiteralPath $dest) {
        attrib -R $dest | Out-Null
        $have = Get-Item -LiteralPath $dest
        $want = Get-Item -LiteralPath $src
        if ($have.Length -eq $want.Length) { return }
    }
    Copy-Item -LiteralPath $src -Destination $dest -Force
    Write-Output $_.Name
}
