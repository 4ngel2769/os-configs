<div align="center">

<img src="docs/logo.png" alt="os-configs" width="120">

# os-configs

**The content bank for [init](https://github.com/4ngel2769/init)**

</div>

---

This repository no longer installs anything by itself. It holds the content that
`init` reads: catalogs, presets, session data and dotfiles. `init` makes the
decisions and runs the installs.

The old entry point still works and now just fetches `init`:

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/4ngel2769/os-configs/main/bootstrap.sh)
```

`install.sh` prints the same command, and `setup.sh` remains an alias for
`bootstrap.sh`. Old flags are mapped where `init` has an equivalent, and named
when it does not.

## Bank layout

Everything `init` consumes lives under `bank/`:

```text
bank/
  bank.json                          manifest: sha256 for every file
  catalog/arco.json                  Arch-only packages
  presets/*.json                     whole-machine choices
  session/session.json               desktops, window managers, display managers
  dotfiles/
    shared/                          every machine
    shell/<shell>/<prompt>/           shell and prompt framework
    session/<desktop>/               desktop environment or window manager
    platform/<server|desktop|laptop>/
    extra/<name>/                    optional profile, e.g. fedora-workstation
```

Later dotfile layers win. A bank is an overlay: embedded content stays
authoritative for anything the bank does not define.

The content root is `bank/` rather than the repository root so the manifest
hashes only content, never `.git`, docs or the retired scripts.

## Publishing a bank

From a checkout of `init` next to this repository:

```bash
go run ./cmd/banktool pack -dir ../os-configs/bank -version bank-2026.12.0
```

That writes `bank.json` and a reproducible `dist/bank.tar.gz` plus its
`.sha256`. Attach both to the `bank-2026.12.0` release. `banktool lint -dir
bank` validates the content first.

`init` pins the bank version per machine, so a new release changes nothing
until the user asks for it.

## Scope

Content only: no disk, bootloader or live-media changes, and no shell logic.
Anything that needs `if`, `for` or `sudo` belongs in `init`.
