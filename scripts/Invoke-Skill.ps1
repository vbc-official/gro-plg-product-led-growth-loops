<#
.SYNOPSIS
PowerShell runner for standalone skill repository gro-plg-product-led-growth-loops.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/gro-plg-product-led-growth-loops'
)

$ErrorActionPreference = 'Stop'
$SkillId = '335'
$SkillSlug = 'gro-plg-product-led-growth-loops'
$RepoUrl = 'https://github.com/vbc-official/gro-plg-product-led-growth-loops.git'

$RequiredInputs = @(
    @{ Field = 'Core Product Workflow'; Detail = 'Step-by-step map of how a user creates, collaborates on, or exports value inside the product.' },
    @{ Field = 'Current Organic & Invite Metrics'; Detail = 'Percentage of signups from invites, shared links, or ''Powered by'' embeds, plus viral cycle time.' },
    @{ Field = 'Target Persona & Use Case'; Detail = 'Whether users collaborate internally (team), externally (clients/vendors), or publish publicly.' },
    @{ Field = 'Onboarding & Activation Rate'; Detail = 'Percentage of invited or organic recipients who complete signup and reach the Aha-Moment.' }
)
$Checklist = @(
    'Diagrammed PLG loop architecture showing inputs, actions, outputs, and reinvestment.',
    'Recipient landing experience wireframe and contextual CTA specs.',
    'K-factor and CAC-multiplier baseline model.',
    'Tracking plan covering loop exposure, sharing rate, and recipient conversion.'
)

$WorkflowSteps = @(
    @{ Step = 'Identify Natural Loop Mechanics'; Actions = @('Audit product touchpoints for Viral Loops (team invites, client approvals), Content Loops (public templates, SEO pages), or Badge Loops (embeddable widgets).', 'Select the loop type that aligns with what users already want to share to get their job done.') },
    @{ Step = 'Map Every Step of the Loop'; Actions = @('Diagram the full cycle: New User -> Core Action -> Share/Publish Output -> External Viewer Sees Value -> Viewer Signs Up -> New User.', 'Measure conversion rate and cycle time at each link in the loop.') },
    @{ Step = 'Design the Recipient Experience'; Actions = @('Ensure shared links, embeds, or templates deliver immediate read/preview value without forcing an immediate signup wall.', 'Place contextual, low-friction CTAs (e.g., ''Duplicate this template'', ''Comment on this doc'') at peak intent.') },
    @{ Step = 'Optimize Loop Velocity and Viral Factor'; Actions = @('Increase the % of activated users who share/invite (e.g., default-open sharing, 1-click guest collaboration).', 'Shorten viral cycle time by triggering collaboration prompts right after the user''s Aha-Moment.') },
    @{ Step = 'Instrument Loop Telemetry'; Actions = @('Track K-factor (invites sent x invite conversion rate) and loop-driven new signups by cohort.', 'Monitor spam/abuse signals to ensure growth loops do not degrade recipient trust.') }
)
$Rules = @(
    'Viral Factor (K) = (Average Invites or Shares per User) x (Recipient Signup Conversion Rate).',
    'Even a sub-viral loop (K = 0.25-0.50) acts as a powerful CAC multiplier: Effective Multiplier = 1 / (1 - K).',
    'Every loop step must have a clearly instrumented event: Loop_Exposed -> Loop_Triggered -> Loop_Converted.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Designing Self-Serve Product-Led Growth (PLG) Viral and Content Loops'
            Category = 'Growth, Paid Ads & CRO'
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
