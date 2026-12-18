<#
.SYNOPSIS
PowerShell runner for standalone skill repository str-seed-series-a-pitch-deck.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/str-seed-series-a-pitch-deck'
)

$ErrorActionPreference = 'Stop'
$SkillId = '380'
$SkillSlug = 'str-seed-series-a-pitch-deck'
$RepoUrl = 'https://github.com/vbc-official/str-seed-series-a-pitch-deck.git'

$RequiredInputs = @(
    @{ Field = 'Stage & Raise Target'; Detail = 'Round stage (Pre-Seed, Seed, Series A), target raise amount, and 18-24 month milestones.' },
    @{ Field = 'Traction & Cohort Metrics'; Detail = 'ARR/MRR growth, NRR, retention curves, pilot conversions, or waitlist velocity.' },
    @{ Field = 'Market & ICP Sizing'; Detail = 'Count of target buyers in core geography and validated annual contract value.' },
    @{ Field = 'Team & Moat Evidence'; Detail = 'Founder-market fit credentials, technical edge, distribution advantage, or IP.' }
)
$Checklist = @(
    '12-to-14-slide narrative outline with takeaway headlines',
    'Slide-by-slide copy and visual chart specification',
    'Bottoms-up TAM/SAM/SOM calculation worksheet',
    'Fundraising appendix covering unit economics, cohort retention, and use of funds'
)

$WorkflowSteps = @(
    @{ Step = 'Define the Narrative Arc and Stage Fit'; Actions = @('Tailor emphasis by stage: Pre-Seed/Seed focuses on insight, team, and early pull; Series A focuses on repeatable GTM and unit economics.', 'Write a 12-sentence outline where each sentence becomes the headline of one slide.') },
    @{ Step = 'Draft Core Problem, Solution, and Why Now'; Actions = @('Quantify the cost of the status quo for the buyer using concrete time, money, or risk numbers.', 'Show the product workflow in 1-2 clean visuals and explain the structural shift making this possible now.') },
    @{ Step = 'Present Traction and Bottoms-Up Market Math'; Actions = @('Display clean charts of revenue growth, cohort retention, or engagement alongside key unit economics.', 'Calculate SOM/SAM/TAM from Target Accounts * ACV rather than citing generic third-party analyst reports.') },
    @{ Step = 'Articulate GTM, Moat, and Competition'; Actions = @('Show how customers are acquired today (channel, CAC, payback) and how that scales over the next 18 months.', 'Position competitors honestly on axes that matter to buyers rather than a rigged all-checkmarks matrix.') },
    @{ Step = 'Finalize the Ask, Use of Funds, and Appendix'; Actions = @('State the exact raise amount, runway duration, and 3-4 measurable milestones the capital unlocks for the next round.', 'Move dense financial tables, detailed org charts, and deep product specs into an appendix.') }
)
$Rules = @(
    'Target 10-14 core slides for live pitching and < 35 words per slide for rapid partner skimming.',
    'Bottoms-Up TAM = Total Qualified Target Accounts * Realistic Annual Contract Value (ACV).',
    'Raise Size = (Planned 18-24 Month Net Burn) * 1.20 Contingency Buffer.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Crafting Clear Seed and Series A Investor Pitch Decks'
            Category = 'Startup, SaaS & Business Finance'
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
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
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
