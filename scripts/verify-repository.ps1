[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$test = Join-Path (Split-Path -Parent $PSScriptRoot) 'tests\Verify-Repository.ps1'
& $test
if ($LASTEXITCODE -ne 0) {
    throw 'Repository verification failed.'
}
