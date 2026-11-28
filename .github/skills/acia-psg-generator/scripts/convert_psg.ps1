param(
    [Parameter(Mandatory=$true)]
    [string]$OutputPath
)
# =============================================================
# convert_psg.ps1
# PURPOSE (for AI): This script re-encodes the PSG output file
#   to UTF-8 without BOM and normalizes all line endings to LF.
#   It is called automatically by the PSG generation skill after
#   writing CLAUDE.md / AGENTS.md / copilot-instructions.md so
#   that the resulting file is always in a consistent encoding
#   regardless of what encoding the AI writing tool used.
# NOTE: Keep all comments ASCII-only. This file is saved as
#   UTF-8 without BOM; PowerShell 5.1 on Japanese Windows reads
#   BOM-less files as CP932, causing parse errors on non-ASCII.
# Usage: convert_psg.ps1 -OutputPath "<output file path>"
# =============================================================
$path = Resolve-Path $OutputPath
$bytes = [System.IO.File]::ReadAllBytes($path)
if ($bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF) {
    # UTF-8 with BOM: strip BOM
    $text = [System.Text.Encoding]::UTF8.GetString($bytes, 3, $bytes.Length - 3)
} else {
    # Try strict UTF-8, fall back to system default (e.g. CP932)
    try {
        $enc = New-Object System.Text.UTF8Encoding($false, $true)
        $text = $enc.GetString($bytes)
    } catch {
        $text = [System.Text.Encoding]::GetEncoding(0).GetString($bytes)
    }
}
$text = $text -replace "`r`n", "`n" -replace "`r", "`n"
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllText($path, $text, $utf8NoBom)
