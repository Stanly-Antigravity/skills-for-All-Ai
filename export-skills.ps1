# PowerShell script to export all custom skills for Git
$GlobalSkillsPath = "C:\Users\amirhosein\.gemini\config\skills"
$RepoPath = $PSScriptRoot

# Get all subdirectories (skills) from the global path
$Skills = Get-ChildItem -Path $GlobalSkillsPath -Directory

foreach ($SkillDir in $Skills) {
    $SkillName = $SkillDir.Name
    $Source = $SkillDir.FullName
    $Dest = Join-Path $RepoPath $SkillName
    
    # Skip any hidden folders or system ones if necessary
    if ($SkillName -like ".*") { continue }
    
    Write-Host "Exporting $SkillName..." -ForegroundColor Green
    # Copy skill folder recursively
    if (!(Test-Path $Dest)) {
        New-Item -ItemType Directory -Path $Dest -Force | Out-Null
    }
    Copy-Item -Path "$Source\*" -Destination $Dest -Recurse -Force
}
