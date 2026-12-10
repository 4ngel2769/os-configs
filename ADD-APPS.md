# Adding apps

Content lives under `bank/` and `init` reads it. There is no installer script to
edit any more. The full field list is in `init`'s
[TECHNICAL.md](https://github.com/4ngel2769/init/blob/master/TECHNICAL.md).

## Catalog entries

Add the app to `bank/catalog/thirdparty.json`:

```json
{
  "apps": [
    {
      "id": "eza",
      "name": "eza",
      "desc": "modern ls replacement",
      "category": "util",
      "url": "https://github.com/eza-community/eza",
      "install": {
        "type": "release",
        "repo": "eza-community/eza",
        "asset_amd64": "eza_x86_64-unknown-linux-gnu.tar.gz",
        "asset_arm64": "eza_aarch64-unknown-linux-gnu.tar.gz",
        "binary": "eza",
        "dest": "~/.local/bin"
      }
    }
  ]
}
```

`category` is one of `web`, `comms`, `dev`, `ai`, `editor`, `media`, `gaming`,
`security`, `osint` or `util`.

Use a package instead of an upstream release when the distro already ships it:

```json
{
  "id": "btop",
  "name": "btop",
  "category": "util",
  "install": { "type": "pm" },
  "by_pm": {
    "pacman": { "type": "pm", "package": "btop" },
    "apt": { "type": "pm", "package": "btop" },
    "dnf": { "type": "pm", "package": "btop" }
  }
}
```

`by_distro` works the same way and wins over `by_pm`, which wins over
`install`. A method of `{"type": "aur", "package": "name"}` installs from the
AUR on Arch only.

Restrict an app to some machine kinds with `platforms` (`server`, `desktop`,
`laptop`). An empty list means everywhere.

Arch-only packages belong in `bank/catalog/arco.json`. They are imported in
bulk and only offered on Arch-based systems.

## Presets

A preset is one JSON file in `bank/presets/`, named after its `id`:

```json
{
  "id": "desktop-dev",
  "name": "Desktop development",
  "desc": "Editors, terminals and the usual build tools.",
  "platforms": ["desktop", "laptop"],
  "shell": "zsh",
  "prompt": "powerlevel10k",
  "session": "gnome",
  "native": ["git", "neovim"],
  "thirdparty": ["ripgrep", "lazygit"]
}
```

Presets only preselect. Anything the catalog cannot resolve on the current
machine is skipped, and the user can change every choice afterwards.

## Session and dotfiles

- `bank/session/session.json`: desktops, window managers and display managers,
  with the package name per distro, family or package manager.
- `bank/dotfiles/`: layered files. `shared/` applies everywhere,
  `shell/<shell>/<prompt>/`, `session/<desktop>/`, `platform/<kind>/` and
  `extra/<name>/` apply when selected. Later layers win, and existing files are
  backed up before being linked.

## Validate and publish

From a checkout of `init` next to this repository:

```bash
go run ./cmd/banktool lint -dir ../os-configs/bank
go run ./cmd/banktool pack -dir ../os-configs/bank -version bank-2026.12.0
```

`pack` rewrites `bank.json` and produces `dist/bank.tar.gz` plus its checksum.
Attach both to a release tagged with the same version.
