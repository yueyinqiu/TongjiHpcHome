# TongjiHpcHome

同济大学 HPC 集群的家目录配置，用 [chezmoi](https://www.chezmoi.io/) 管理。

- 集群上 `$HOME` = `/share/home/u13070/data/sa9498023bdef3504`
- chezmoi 源目录 = 本仓库，须放在 `$HOME/TongjiHpcHome`

## 内容

| 源文件 | 目标文件 | 说明 |
|---|---|---|
| `dot_config/chezmoi/chezmoi.toml.tmpl` | `~/.config/chezmoi/chezmoi.toml` | chezmoi 自身配置（source/dest 路径，按 `$HOME` 渲染） |
| `dot_config/nix/nix.conf.tmpl` | `~/.config/nix/nix.conf` | nix 配置，include access-tokens.conf |

`.chezmoiignore` 排除 `README.md` / `LICENSE`，避免它们被渲染进 `$HOME`。

## 首次部署（bootstrap）

```bash
# 1. 把本仓库放到 $HOME/TongjiHpcHome（clone 或拷贝均可）
git clone <repo-url> ~/TongjiHpcHome

# 2. 安装 chezmoi（官方安装器，无 root，装到 ~/.local/bin）：
#    bash <(curl -fsLS get.chezmoi.io)
#    或集群有 nix 的话：nix-shell -p chezmoi
mkdir -p ~/.local/bin

# 3. 首次 apply：显式指定源目录（destDir 默认就是 $HOME，可省略）
chezmoi --source "$HOME/TongjiHpcHome" apply

# 4. 此后 ~/.config/chezmoi/chezmoi.toml 已就位，日常直接用：
chezmoi diff
chezmoi apply
```

## 日常使用

```bash
chezmoi cd                            # 进入源目录（即本仓库）
chezmoi add ~/.bashrc                 # 新文件纳管
chezmoi edit ~/.config/nix/nix.conf   # 编辑源模板
chezmoi apply                         # 渲染写入目标
chezmoi re-add                        # 目标被程序改过？收回源
chezmoi git status / git ...          # 源目录就是 git 仓库
```

## 注意

- `~/.config/nix/access-tokens.conf` 是秘密文件，**不在仓库里**，需在集群上自行创建
  （之后可用 chezmoi + age/pass 加密纳管）。它不存在时 nix 读配置会报错。
- chezmoi 写的是**真实文件**而非符号链接：程序改写目标文件不会破坏仓库，
  用 `chezmoi re-add` 收回改动即可。
- **不要在 erthane（home-manager 管理 nix.conf 的机器）上 apply 本仓库**，
  会覆盖 home-manager 生成的 `~/.config/nix/nix.conf`。本仓库只用于 HPC。