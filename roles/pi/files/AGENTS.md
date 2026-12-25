# Host Instructions

## Environment: Tongji HPC

- Target host is a Tongji HPC account with an isolated home space
  (TongjiHpcRegistrar). No root access.
- This home's configuration is managed by the TongjiHpcHome repo (Ansible):
  edit files under `roles/` and run `./apply.sh`; don't hand-edit deployed
  dotfiles expecting changes to persist.
- Nix is not formally installed, but the `nix` command is available:
  use `nix shell` / `nix run` with nixpkgs refs for temporary tools.
  Wrappers in `~/.local/bin` (e.g. `pi`, `ansible-playbook`) go through nix.
- Proxies (all_proxy etc.) are exported by ~/.bashrc.

## Filesystem

- NEVER walk/search `/` or `/nix/store` (`find /`, `rg /`, `grep -r /`,
  `ls -R /`, `locate`, `tree /`...). It hangs and wastes huge resources.
- Scope every search to a known subdirectory.
- For store paths, read the exact path directly (`readlink`, `nix path-info`);
  otherwise fetch online.

## pi sandbox

- The pi sandbox plugin (@xzzpig/pi-sandbox) is enabled; see
  ~/.pi/agent/sandbox.json for details (tool execution is sandboxed;
  ~/.pi/agent is read-only from inside pi).
- API credentials live in ~/.pi/agent/auth.json — a secret file that is
  NOT in the repo; create it manually on this host (mode 600).

## Git

- Never `commit`/`push` (or rewrite/publish history) unless asked.
- `git add` is ok when needed (e.g. flake build), but never implies
  commit/push.