# new-topic.ps1
# Scaffolds a new blank topic YAML file
# Usage: .\scripts\new-topic.ps1 -Name "ExcursionApproval"

param(
    [Parameter(Mandatory=$true)]
    [string]$Name
)

$ProjectRoot = Split-Path -Parent $PSScriptRoot
$TopicsFolder = Join-Path $ProjectRoot "solution\botcomponents\topics"
$OutputFile = Join-Path $TopicsFolder "$Name.yaml"

if (Test-Path $OutputFile) {
    Write-Error "Topic already exists: $OutputFile"
    exit 1
}

$template = @"
kind: AdaptiveDialog
beginDialog:
  kind: OnRecognizedIntent
  id: main
  intent:
    triggerQueries:
      - ADD TRIGGER PHRASE 1
      - ADD TRIGGER PHRASE 2
      - ADD TRIGGER PHRASE 3
  actions:
    - kind: SendActivity
      id: templateOutput
      activity: |
        ✅ **Here is your $Name Agent template.**
        Copy everything between the lines into Copilot Studio
        → Agent Instructions field.

        ---

        AGENT NAME: $Name

        INSTRUCTIONS:
        You are a [ROLE] assistant for [SCHOOL NAME].
        Your job is to help [AUDIENCE] with [TASK].

        When someone starts a conversation, ask ONE question at a time:
        1. [FIRST QUESTION]
        2. [SECOND QUESTION]
        3. [THIRD QUESTION]

        Based on their answers, [DESCRIBE OUTPUT].

        RULES:
        - Ask only one question at a time.
        - Confirm before taking any action.
        - Stay on topic — refer other questions to [CONTACT].

        SCOPE: [TASK AREA] only.

        ---

        💡 Replace all [PLACEHOLDERS] before pasting into
        Copilot Studio → Instructions field → Save.
"@

Set-Content $OutputFile $template -Encoding UTF8

# Register in manifest
$ManifestFile = Join-Path $ProjectRoot "solution\botcomponents\AgentManifest.json"
$manifest = Get-Content $ManifestFile -Raw | ConvertFrom-Json
$manifest.topics += $Name
$manifest | ConvertTo-Json -Depth 10 | Set-Content $ManifestFile -Encoding UTF8

Write-Host "✅ Created: solution\botcomponents\topics\$Name.yaml" -ForegroundColor Green
Write-Host "✅ Registered in AgentManifest.json" -ForegroundColor Green
Write-Host ""
Write-Host "Next: Edit the new file and fill in the placeholders."
