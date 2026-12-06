param([string]$Target = ".")
$ErrorActionPreference = "Stop"
$root = git -C $Target rev-parse --show-toplevel
if ($LASTEXITCODE -ne 0) { throw "Target must be a Git repository" }
$dest = Join-Path $root ".github/skills"
$source = Join-Path (Split-Path $PSScriptRoot -Parent) ".github/skills"
foreach ($skill in @("debate-review","babysit-pr")) { if (Test-Path (Join-Path $dest $skill)) { throw "Skill already exists: $skill" } }
New-Item -ItemType Directory -Force -Path $dest | Out-Null
foreach ($skill in @("debate-review","babysit-pr")) { Copy-Item -Recurse (Join-Path $source $skill) $dest }
Write-Output "Installed skills; review and commit them in $root"
