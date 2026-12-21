$root = Split-Path -Parent $PSScriptRoot
Set-Location $root

$topics = Get-ChildItem -Directory |
    Where-Object { $_.Name -match '^\d{2}-' }

$total = 0

$readme = @(
    "# Striver A2Z DSA Journey"
    ""
    "My Data Structures and Algorithms journey using C++."
    ""
    "## Progress Dashboard"
    ""
    "| Topic | Solutions | Status |"
    "|---|---:|---|"
)

foreach ($topic in $topics) {

    $count = @(Get-ChildItem $topic.FullName `
        -Recurse -File -Filter "*.cpp").Count

    $total += $count

    $name = $topic.Name -replace '^\d{2}-', ''
    $name = $name -replace '-', ' '

    if ($count -gt 0) {
        $status = "In Progress"
    } else {
        $status = "Not Started"
    }

    $readme += "| $name | $count | $status |"
}

$readme += ""
$readme += "**Total solutions saved: $total**"
$readme += ""
$readme += "Last updated: $(Get-Date -Format 'dd MMM yyyy')"
$readme += ""
$readme += "## Learning Resource"
$readme += "[Striver A2Z DSA Sheet](https://takeuforward.org/prep-hub/strivers-a2z-dsa-sheet)"

$readme | Set-Content README.md -Encoding UTF8

Write-Host "Progress updated successfully!" -ForegroundColor Green
Write-Host "Total solutions saved: $total" -ForegroundColor Cyan