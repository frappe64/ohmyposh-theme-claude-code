# Renders the status line for every file in samples/ (or those matching -Name).
# In the samples, resets_at is seconds from now; it becomes a real timestamp here.
param([string]$Name = '*')

$theme = Join-Path $PSScriptRoot 'statusline.omp.json'
$now = [DateTimeOffset]::UtcNow.ToUnixTimeSeconds()

$samples = Get-ChildItem (Join-Path $PSScriptRoot 'samples') -Filter *.json |
    Where-Object BaseName -Like $Name | Sort-Object Name
if (-not $samples) { throw "No sample matches '$Name'." }

foreach ($file in $samples) {
    $data = Get-Content $file -Raw | ConvertFrom-Json
    $data | Add-Member cwd $PSScriptRoot
    $data | Add-Member workspace @{ current_dir = $PSScriptRoot; project_dir = $PSScriptRoot }
    foreach ($limit in $data.rate_limits.five_hour, $data.rate_limits.seven_day) {
        if ($limit) { $limit.resets_at += $now }
    }
    Write-Host $file.BaseName
    $data | ConvertTo-Json -Depth 10 -Compress | oh-my-posh claude --config $theme
    Write-Host "`n"
}
