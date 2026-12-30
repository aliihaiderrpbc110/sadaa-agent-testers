# One-time interactive secret setup for SADAA Agent Testers (Windows PowerShell)
# Run from C:\Users\Shadow\Documents\sadaa-agent-testers:
#   powershell -ExecutionPolicy Bypass -File .\setup-sadaa.ps1
$ErrorActionPreference = "Continue"

Write-Host "=== SADAA Agent Testers Setup ===" -ForegroundColor Cyan

# Step 1: Run upstream setup.ps1 (reuses existing RSA keypair & ARTIFACT_PASSPHRASE,
# and securely prompts for CLAUDE_CODE_OAUTH_TOKEN or ANTHROPIC_API_KEY)
powershell -ExecutionPolicy Bypass -File .\setup.ps1
if ($LASTEXITCODE -ne 0) {
  Write-Host "setup.ps1 exited with code $LASTEXITCODE" -ForegroundColor Red
  exit $LASTEXITCODE
}

# Step 2: Check SOURCE_REPO_TOKEN (required because aliihaiderrpbc110/SadaaMobile is private)
$secrets = (gh secret list --json name -q ".[].name") -split "`n"
if ($secrets -notcontains "SOURCE_REPO_TOKEN") {
  Write-Host ""
  Write-Host "SadaaMobile is a PRIVATE repo, so GitHub Actions needs a read-only token (SOURCE_REPO_TOKEN)." -ForegroundColor Yellow
  Write-Host "Create a Fine-Grained Personal Access Token at:"
  Write-Host "  https://github.com/settings/personal-access-tokens/new" -ForegroundColor Green
  Write-Host "  - Repository access: Only select repositories -> aliihaiderrpbc110/SadaaMobile"
  Write-Host "  - Repository permissions -> Contents: Read-only"
  Write-Host ""
  while ($true) {
    $secure = Read-Host "Paste your SOURCE_REPO_TOKEN (hidden)" -AsSecureString
    $bstr = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($secure)
    try { $plain = [Runtime.InteropServices.Marshal]::PtrToStringAuto($bstr) -replace '\s', '' }
    finally { [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($bstr) }
    if (-not $plain) { Write-Host "Nothing pasted, try again."; continue }
    break
  }
  $plain | gh secret set SOURCE_REPO_TOKEN
  Remove-Variable plain
  Write-Host "Secret SOURCE_REPO_TOKEN set." -ForegroundColor Green
} else {
  Write-Host "Secret SOURCE_REPO_TOKEN is already configured." -ForegroundColor Green
}

Write-Host ""
Write-Host "=== All secrets ready! Run SADAA tests with: ===" -ForegroundColor Cyan
Write-Host ""
Write-Host "1) Quick 4-phone test (Android Dark/Large-Font + Urdu RTL + iOS):" -ForegroundColor Yellow
Write-Host '   gh workflow run agent-testers.yml -f source_repo=aliihaiderrpbc110/SadaaMobile -f app_dir=. -f app_id=com.sadaa.one -f framework=flutter -f brief=briefs/sadaa.md -f android_personas=malik,grace,hamza -f ios_personas=zainab'
Write-Host ""
Write-Host "2) Watch live progress:" -ForegroundColor Yellow
Write-Host "   gh run watch"
Write-Host ""
Write-Host "3) Download & decrypt visual report + screenshots (after run finishes):" -ForegroundColor Yellow
Write-Host '   $id = gh run list --workflow agent-testers.yml -L 1 --json databaseId -q ".[0].databaseId"'
Write-Host '   & "C:\Program Files\Git\bin\bash.exe" scripts/collect.sh $id'
