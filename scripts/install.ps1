$ErrorActionPreference = "Stop"

$ProjectDir = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$CodexRoot = if ($env:CODEX_HOME) { $env:CODEX_HOME } else { Join-Path $HOME ".codex" }
$TargetDir = Join-Path $CodexRoot "pets/martin"

New-Item -ItemType Directory -Force -Path $TargetDir | Out-Null
Copy-Item -Force (Join-Path $ProjectDir "pet/pet.json") (Join-Path $TargetDir "pet.json")
Copy-Item -Force (Join-Path $ProjectDir "pet/spritesheet.webp") (Join-Path $TargetDir "spritesheet.webp")

Write-Host "Martin installed to $TargetDir"
Write-Host "Restart Codex Desktop if the pet does not appear immediately."

