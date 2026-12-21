[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot

foreach ($required in @('README.md', '.gitignore', 'LICENSE', 'docs\architecture.md', 'scripts\verify-repository.ps1')) {
    if (-not (Test-Path -LiteralPath (Join-Path $root $required))) {
        throw "Required repository file is missing: $required"
    }
}

$text = Get-Content -LiteralPath (Join-Path $root 'README.md') -Raw
if ($text -notmatch 'propulsion and rapid-prototyping') {
    throw 'README does not describe the repository role.'
}

$secretPatterns = @(
    'BEGIN (RSA|OPENSSH|PGP) PRIVATE KEY',
    'github_pat_[A-Za-z0-9_]+',
    'ghp_[A-Za-z0-9]+'
)
foreach ($file in Get-ChildItem -LiteralPath $root -Recurse -File) {
    if ($file.FullName -match '\\\.git\\') { continue }
    $content = [IO.File]::ReadAllText($file.FullName)
    foreach ($pattern in $secretPatterns) {
        if ($content -match $pattern) {
            throw "Potential secret material found in $($file.FullName)"
        }
    }
}

Write-Output 'Repository structure and secret scan: PASS'
