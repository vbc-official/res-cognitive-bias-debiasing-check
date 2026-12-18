<#
.SYNOPSIS
PowerShell runner for standalone skill repository res-cognitive-bias-debiasing-check.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/res-cognitive-bias-debiasing-check'
)

$ErrorActionPreference = 'Stop'
$SkillId = '469'
$SkillSlug = 'res-cognitive-bias-debiasing-check'
$RepoUrl = 'https://github.com/vbc-official/res-cognitive-bias-debiasing-check.git'

$RequiredInputs = @(
    @{ Field = 'Decision Memo or Proposal'; Detail = 'The argument, forecast, or plan being evaluated.' },
    @{ Field = 'Historical Context'; Detail = 'Prior spend, time invested, initial anchors, and who champions the proposal.' },
    @{ Field = 'Evidence Cited'; Detail = 'Data points, anecdotes, or benchmarks used to justify the recommendation.' },
    @{ Field = 'Alternatives Considered'; Detail = 'Other options evaluated (or omitted) alongside the favored choice.' }
)
$Checklist = @(
    'Structured 6-bias audit scorecard (Confirmation, Sunk-Cost, Anchoring, Availability, Planning Fallacy, Groupthink).',
    'Specific evidence quotes or gaps flagged in the reviewed proposal.',
    'Clean-slate and reference-class recalibration notes.',
    'Concrete debiasing actions required before decision sign-off.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Auditing Major Decisions Against Confirmation, Sunk-Cost, and Anchoring Biases'
            Category = 'Research, Learning & Critical Thinking'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
