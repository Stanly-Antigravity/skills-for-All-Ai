# Gemini & Antigravity AI Custom Skills

A collection of custom skills for the Gemini Enterprise Agent Platform and Antigravity coding assistant to automate development tasks, database administration, scientific research, and more.

## Installation & Usage

To install and use these skills in your Gemini/Antigravity workspace:

### Method 1: Manual Copy
1. Download the skill folder(s) you need.
2. Copy them to the local skills directory on your machine:
   * **Windows:** `C:\Users\<Your-Username>\.gemini\config\skills\`
   * **macOS / Linux:** `~/.gemini/config/skills/`

### Method 2: Dynamic Reference via `skills.json`
You can reference the local path of the downloaded repository in your custom configuration file (`skills.json` inside your customizations root):
```json
{
  "entries": [
    { "path": "path/to/cloned/repository/skills" }
  ]
}
```

---

## Developer Guide (Export & Sync)

If you have added new skills locally and want to export all of them to this repository:

1. Open PowerShell in this folder.
2. Allow script execution for the session (if needed):
   ```powershell
   Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
   ```
3. Run the export script to sync all skills from your global directory to this workspace:
   ```powershell
   .\export-skills.ps1
   ```
4. Commit and push your changes to GitHub:
   ```powershell
   git add .
   git commit -m "Update and export all skills"
   git push
   ```
