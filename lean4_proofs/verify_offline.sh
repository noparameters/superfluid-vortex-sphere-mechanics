#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
if [ -d "$HOME/.elan/bin" ]; then export PATH="$HOME/.elan/bin:$PATH"; fi
echo "=== OFFLINE LEAN 4 FORMAL PROOF VERIFICATION (ZERO NETWORK CALLS) ==="
lean --version
lake build SuperfluidMechanics SuperfluidMechanics.RiemannAudit
lake env lean SuperfluidMechanics.lean
lake env lean SuperfluidMechanics/RiemannAudit.lean
echo "=== ALL SUPERFLUID MECHANICS & RIEMANN AUDIT THEOREMS KERNEL-VERIFIED ==="
