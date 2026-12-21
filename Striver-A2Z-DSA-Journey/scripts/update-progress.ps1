$root = Split-Path -Parent $PSScriptRoot
Set-Location $root

$targets = [ordered]@{
    "01-Basics" = 54
    "02-Sorting" = 7
    "03-Arrays" = 40
    "04-Binary-Search" = 32
    "05-Strings" = 15
    "06-Linked-List" = 31
    "07-Recursion-Backtracking" = 25
    "08-Bit-Manipulation" = 18
    "09-Stack-Queue" = 30
    "10-Sliding-Window-Two-Pointers" = 12
    "11-Heaps" = 17
    "12-Greedy" = 15
    "13-Binary-Trees" = 39
    "14-Binary-Search-Trees" = 16
    "15-Graphs" = 53
    "16-Dynamic-Programming" = 55
    "17-Tries" = 7
    "18-Advanced-Strings" = 9
}

function Get-ProgressBar($percent) {
    $filled = [Math]::Floor($percent / 10)
    $filled = [Math]::Min(10, $filled)

    return ("#" * $filled) + ("-" * (10 - $filled))
}

$totalSolved = 0
$totalQuestions = ($targets.Values | Measure-Object -Sum).Sum

$rows = @()

foreach ($topic in $targets.Keys) {

    $target = $targets[$topic]

    $solved = @(Get-ChildItem -Path $topic `
        -Recurse -File -Filter "*.cpp" |
        Where-Object {
            $_.Name -ne "tempCodeRunnerFile.cpp"
        }).Count

    $totalSolved += $solved

    $percent = [Math]::Round(($solved / $target) * 100, 1)
    $bar = Get-ProgressBar $percent

    $name = $topic -replace '^\d{2}-', ''
    $name = $name -replace '-', ' '

    $rows += "| $name | $solved/$target | $bar | $percent% |"
}

$overall = [Math]::Round(
    ($totalSolved / $totalQuestions) * 100, 2
)

$overallBar = Get-ProgressBar $overall

$readme = @(
    "# Striver A2Z DSA Journey"
    ""
    "Learning Data Structures and Algorithms using C++."
    ""
    "## Overall Progress"
    ""
    "**Solutions:** $totalSolved / $totalQuestions"
    ""
    "**Completion:** $overall%"
    ""
    "**Progress:** ``$overallBar``"
    ""
    "## Topic-wise Progress"
    ""
    "| Topic | Solutions | Progress | Percentage |"
    "|---|---:|---|---:|"
)

$readme += $rows

$readme += @(
    ""
    "## Learning Resource"
    ""
    "[Striver A2Z DSA Sheet](https://takeuforward.org/prep-hub/strivers-a2z-dsa-sheet)"
    ""
    "Last updated: $(Get-Date -Format 'dd MMM yyyy')"
)

$readme | Set-Content README.md -Encoding UTF8

Write-Host "Progress updated!" -ForegroundColor Green
Write-Host "Solutions: $totalSolved/$totalQuestions"
Write-Host "Completion: $overall%"