#!/usr/bin/env bash
# [wxcode] post-upgrade.sh
# Executar após upgrade do GitLab CE.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "[wxcode-devops] Running post-upgrade..."

# Re-aplicar rebrand
bash "$SCRIPT_DIR/../rebrand/apply-rebrand.sh"

# Verificar rebrand
bash "$SCRIPT_DIR/verify-rebrand.sh"

echo "[wxcode-devops] Post-upgrade complete."
