# PowerShell script to export custom skills for Git
$GlobalSkillsPath = "C:\Users\amirhosein\.gemini\config\skills"
$RepoPath = $PSScriptRoot

# List of skills to export (Edit this list or keep empty to select interactively)
$SkillsToExport = @("caveman", "create-skill", "skill-repair") # Example skills

foreach ($Skill in $SkillsToExport) {
    $Source = Join-Path $GlobalSkillsPath $Skill
    $Dest = Join-Path $RepoPath $Skill
    if (Test-Path $Source) {
        Write-Host "Exporting $Skill..." -ForegroundColor Green
        Copy-Item -Path $Source -Destination $Dest -Recurse -Force
    } else {
        Write-Warning "Skill $Skill not found in global skills directory."
    }
}
