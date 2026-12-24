exec nix shell github:NixOS/nixpkgs/nixos-26.11#ansible \
  -c ansible-playbook -i inventory.ini playbook.yml  --check --diff