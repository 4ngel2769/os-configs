#!/usr/bin/env bash
# The bash installer is gone. This file stays so old links print something
# useful instead of a 404.
set -euo pipefail

cat <<'EOF'
install.sh is retired: the installer now lives in init.

  bash <(curl -fsSL https://raw.githubusercontent.com/4ngel2769/os-configs/main/bootstrap.sh)

or, from a checkout: ./bootstrap.sh

The os-configs repository is the content bank (catalogs, presets, session data
and dotfiles). init reads it and does the installing.
EOF
