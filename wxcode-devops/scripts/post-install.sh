#!/usr/bin/env bash
# [wxcode] post-install.sh
# Executar após instalação do GitLab CE.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "[wxcode-devops] Running post-install..."

# Aplicar rebrand
bash "$SCRIPT_DIR/../rebrand/apply-rebrand.sh"

echo "[wxcode-devops] Post-install complete."
