# Ralph Loop Wrapper - PowerShell Native (Absolute Paths)
$ErrorActionPreference = "Stop"

$env:PATH += ";C:\Users\mehul\AppData\Roaming\npm"

$RalphTs = "C:\Users\mehul\OneDrive\Desktop\Studio\PROJECTS\shadowczarengine\open-ralph-wiggum\ralph.ts"
$PromptFile = "C:\Users\mehul\OneDrive\Desktop\Studio\PROJECTS\shadowczarengine\_bmad-output\ralph-loops\epic-jelly-webgpu\PROMPT.md"

$env:ZAI_API_KEY = "95c18ffa50c44431bc889c9fb9dc8b7e.el169nLKqJxwSGmD"
$env:OPENAI_API_KEY = $env:ZAI_API_KEY

Write-Host "Starting Ralph Loop with GLM 4.7 (Z AI)..." -ForegroundColor Green
bun $RalphTs --file $PromptFile --agent opencode --model zai-coding-plan/glm-4.7 --max-iterations 50 --completion-promise COMPLETE
