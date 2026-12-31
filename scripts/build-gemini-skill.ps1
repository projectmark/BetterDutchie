<#
.SYNOPSIS
    Bouwt het kant-en-klare Gemini-vaardigheidspakket gemini-app\better-dutchie.zip op uit de bronbestanden.
#>
[CmdletBinding()]
param(
    [string]$OutputZip
)

$ErrorActionPreference = 'Stop'
$sourceRoot = Split-Path -Parent $PSScriptRoot
if ([string]::IsNullOrWhiteSpace($OutputZip)) {
    $OutputZip = Join-Path $sourceRoot 'gemini-app\better-dutchie.zip'
}

# Gemini Apps verwacht SKILL.md direct in de hoofdmap van de zip (zonder extra bovenliggende map)
# en zonder bestanden zonder extensie (daarom LICENSE.txt).
$files = @(
    @{ Entry = 'SKILL.md'; Path = (Join-Path $sourceRoot 'gemini-app\better-dutchie\SKILL.md') },
    @{ Entry = 'references/dutch-style-guide.md'; Path = (Join-Path $sourceRoot 'skills\dutch-style-guide\references\dutch-style-guide.md') },
    @{ Entry = 'LICENSE.txt'; Path = (Join-Path $sourceRoot 'LICENSE') },
    @{ Entry = 'NOTICE.md'; Path = (Join-Path $sourceRoot 'NOTICE.md') }
)

foreach ($file in $files) {
    if (-not (Test-Path $file.Path -PathType Leaf)) {
        throw "Bronbestand ontbreekt: $($file.Path)"
    }
}

$outputDir = Split-Path -Parent $OutputZip
if (-not (Test-Path $outputDir)) {
    New-Item -ItemType Directory -Path $outputDir -Force | Out-Null
}

Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
if (Test-Path $OutputZip) {
    Remove-Item -Path $OutputZip -Force
}

$zip = [System.IO.Compression.ZipFile]::Open($OutputZip, [System.IO.Compression.ZipArchiveMode]::Create)
try {
    foreach ($file in $files) {
        [void][System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile(
            $zip,
            $file.Path,
            $file.Entry,
            [System.IO.Compression.CompressionLevel]::Optimal
        )
    }
} finally {
    $zip.Dispose()
}

# Controleer de inhoud en exacte padnamen (met forward slashes en SKILL.md in de root)
$verifyZip = [System.IO.Compression.ZipFile]::OpenRead($OutputZip)
try {
    $entryNames = @($verifyZip.Entries | ForEach-Object { $_.FullName })
    foreach ($file in $files) {
        if ($entryNames -notcontains $file.Entry) {
            throw "Verwachte entry ontbreekt in zip: $($file.Entry)"
        }
    }
} finally {
    $verifyZip.Dispose()
}

$zipSize = (Get-Item $OutputZip).Length
Write-Host "Gemini-vaardigheidspakket gebouwd en gecontroleerd ($zipSize bytes):" -ForegroundColor Green
Write-Host "  $OutputZip" -ForegroundColor Cyan
