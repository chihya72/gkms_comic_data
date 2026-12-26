#requires -Version 7.0
[CmdletBinding()]
param([string]$Destination = (Join-Path $PWD 'texture2d-comic.zip'))
$ErrorActionPreference = 'Stop'
$root = Split-Path -LiteralPath $PSScriptRoot
$source = Join-Path $root 'image\comic'
$files = @(Get-ChildItem -LiteralPath $source -File -Recurse -Filter '*.png' | Sort-Object FullName)
$single = $four = 0
foreach ($file in $files) {
    $key = [IO.Path]::GetRelativePath($source, $file.FullName).Replace('\','/')
    if ($key -cmatch '^1ko/img_general_comic_[0-9]{4}\.png$') {
        $single++
        $expected = 1024,1024
    } elseif ($key -cmatch '^4ko/(img_general_comic4_(?:radio-)?[0-9]{4})(-thumb)?\.png$') {
        $stem = $Matches[1]
        if ($Matches[2]) {
            $expected = 256,256
            $pair = "$stem.png"
        } else {
            $four++
            $expected = 512,2048
            $pair = "$stem-thumb.png"
        }
        if (!(Test-Path -LiteralPath (Join-Path $file.DirectoryName $pair) -PathType Leaf)) {
            throw "Missing $pair"
        }
    } else { throw "Unknown comic name $key" }
    $stream = $file.OpenRead()
    try {
        $head = [byte[]]::new(24)
        $stream.ReadExactly($head, 0, 24)
        $w = [Net.IPAddress]::NetworkToHostOrder([BitConverter]::ToInt32($head,16))
        $h = [Net.IPAddress]::NetworkToHostOrder([BitConverter]::ToInt32($head,20))
        if ([BitConverter]::ToString($head,0,8) -ne '89-50-4E-47-0D-0A-1A-0A' -or
            $w -ne $expected[0] -or $h -ne $expected[1]) { throw "Unexpected PNG $key ($w x $h)" }
    } finally { $stream.Dispose() }
}
Write-Host "$single single-panel, $four four-panel, $($files.Count) PNGs"
$files += Get-Item -LiteralPath (Join-Path $root 'comic_version.txt')
$zip = [IO.Compression.ZipFile]::Open($Destination, [IO.Compression.ZipArchiveMode]::Create)
try {
    foreach ($file in $files) {
        $name = [IO.Path]::GetRelativePath($root, $file.FullName).Replace('\','/')
        [void][IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, $file.FullName, "texture2d-comic/$name", [IO.Compression.CompressionLevel]::Optimal)
    }
} finally { $zip.Dispose() }
