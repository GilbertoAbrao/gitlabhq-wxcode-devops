#!/usr/bin/env bash
# [wxcode] sync-upstream.sh
# Sincroniza branch main com upstream do GitLab CE.

set -euo pipefail

echo "[wxcode-devops] Syncing with upstream..."

git fetch upstream --tags
git checkout master
git merge upstream/master
git push origin master

echo "[wxcode-devops] Upstream sync complete."
