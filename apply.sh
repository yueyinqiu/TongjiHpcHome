#!/usr/bin/env bash
# 部署 dotfiles（幂等，可重复执行）。
# 预览变更而不实际应用：./apply.sh --check --diff
set -euo pipefail
cd "$(dirname "$0")"
exec nix shell github:NixOS/nixpkgs/nixos-26.11#ansible \
  -c ansible-playbook -i inventory.ini playbook.yml "$@"