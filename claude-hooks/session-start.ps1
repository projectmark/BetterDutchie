$ErrorActionPreference = 'Stop'

try {
    $rulesPath = Join-Path (Split-Path -Parent $PSScriptRoot) 'rules\AGENTS.md'
    if (-not (Test-Path -LiteralPath $rulesPath -PathType Leaf)) {
        exit 0
    }

    $utf8NoBom = New-Object System.Text.UTF8Encoding($false)
    $raw = [System.IO.File]::ReadAllText($rulesPath, $utf8NoBom)
    $content = ($raw -replace '(?s)^---\r?\n.*?\r?\n---\r?\n*', '').Trim()

    if ($content.Length -gt 0) {
        $payload = @{
            hookSpecificOutput = @{
                hookEventName     = 'SessionStart'
                additionalContext = $content
            }
        } | ConvertTo-Json -Depth 4 -Compress

        $bytes = $utf8NoBom.GetBytes($payload)
        $stdout = [Console]::OpenStandardOutput()
        $stdout.Write($bytes, 0, $bytes.Length)
        $stdout.Flush()
    }
} catch {
    # Fail gracefully so the hook never blocks a Claude Code session.
}

exit 0
