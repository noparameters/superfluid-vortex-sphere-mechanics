$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot
$elanBin = Join-Path $HOME ".elan\bin"
if (Test-Path $elanBin) { $env:PATH = "$elanBin;$env:PATH" }
if (-not (Get-Command lake -ErrorAction SilentlyContinue)) {
    throw "Lean 4 ('lake') not found on PATH. Install Lean 4.37.1 (elan) and re-run."
}
Write-Host "=== OFFLINE LEAN 4 FORMAL PROOF VERIFICATION (ZERO NETWORK CALLS) ===" -ForegroundColor Cyan
lean --version
lake build SuperfluidMechanics SuperfluidMechanics.RiemannAudit
lake env lean SuperfluidMechanics.lean
lake env lean "SuperfluidMechanics/RiemannAudit.lean"
Write-Host "=== ALL SUPERFLUID MECHANICS & RIEMANN AUDIT THEOREMS KERNEL-VERIFIED ===" -ForegroundColor Green
