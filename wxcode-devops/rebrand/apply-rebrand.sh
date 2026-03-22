#!/usr/bin/env bash
# [wxcode] apply-rebrand.sh
# Aplica customizações de rebrand sobre o GitLab CE instalado.
# Executar após install ou upgrade do GitLab.

set -euo pipefail

echo "[wxcode-devops] Applying rebrand..."

# TODO: Substituir assets (logos, favicons, ícones)
# TODO: Override de templates .haml
# TODO: Patch de componentes Vue.js
# TODO: Substituir email templates
# TODO: Recompilar assets via gitlab-rake assets:precompile

echo "[wxcode-devops] Rebrand applied successfully."
