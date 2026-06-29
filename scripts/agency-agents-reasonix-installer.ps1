$ErrorActionPreference = "Stop"
$SKILLS_DIR = "C:\Users\30241\AppData\Roaming\reasonix\global-workspace\.reasonix\skills"
$ZIP_PATH = "$env:TEMP\agency-agents-zh.zip"
$EXTRACT_DIR = "$env:TEMP\agency-agents-zh-extracted"
$REPO_DIR = "$EXTRACT_DIR\agency-agents-zh-main"

$AGENT_DIRS = @("academic","design","engineering","finance","game-development","gis","hr","legal","marketing","paid-media","product","project-management","sales","security","spatial-computing","specialized","supply-chain","support","testing")

$total=0;$ok=0;$skip=0

Write-Host "=== Step 1: Downloading repo ==="
$wc = New-Object System.Net.WebClient
$wc.DownloadFile("https://github.com/jnMetaCode/agency-agents-zh/archive/main.zip", $ZIP_PATH)
Write-Host "  Downloaded"

Write-Host "=== Step 2: Extracting ==="
if (Test-Path $EXTRACT_DIR) { Remove-Item -Recurse -Force $EXTRACT_DIR }
Expand-Archive -Path $ZIP_PATH -DestinationPath $EXTRACT_DIR
Write-Host "  Extracted"

Write-Host "=== Step 3: Converting agents ==="
foreach ($dir in $AGENT_DIRS) {
    $dirPath = Join-Path $REPO_DIR $dir
    if (-not (Test-Path $dirPath)) { continue }
    $files = Get-ChildItem -Path $dirPath -Filter "*.md" -File
    foreach ($file in $files) {
        $total++
        $slug = [System.IO.Path]::GetFileNameWithoutExtension($file.Name)
        $content_raw = Get-Content -Path $file.FullName -Raw

        # Extract fields using simple line-based parsing
        $name = $null; $desc = $null; $infm = $false; $pastFm = $false; $bodyLines = @()
        foreach ($line in ($content_raw -split "`n")) {
            $tline = $line.TrimEnd("`r")
            if ($tline -eq "---") {
                if (-not $infm) { $infm = $true; continue }
                $pastFm = $true; continue
            }
            if ($infm -and -not $pastFm) {
                if ($tline -match "^name:\s*(.+)$") { $name = $matches[1] }
                if ($tline -match "^description:\s*(.+)$") { $desc = $matches[1] }
            }
            if ($pastFm) { $bodyLines += $line }
        }
        $body = $bodyLines -join "`r`n"

        $skillDir = Join-Path $SKILLS_DIR $slug
        New-Item -ItemType Directory -Force -Path $skillDir | Out-Null
        $skillContent = "---`r`nname: $slug`r`ndescription: $desc`r`n---`r`n$body"
        [System.IO.File]::WriteAllText((Join-Path $skillDir "SKILL.md"), $skillContent, [System.Text.UTF8Encoding]::new($false))
        $ok++
        if ($ok % 50 -eq 0) { Write-Host "  Converted $ok agents..." }
    }
}

Write-Host "=== Step 4: Cleaning up ==="
Remove-Item -Recurse -Force $EXTRACT_DIR
Remove-Item -Force $ZIP_PATH

Write-Host "=== Done! ==="
Write-Host "Total files: $total | Installed: $ok | Skipped: $skip"
