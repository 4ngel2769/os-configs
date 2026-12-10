# Flow

The installer is `init` now. This repository only supplies content, so the flow
here is short.

```
bootstrap.sh (old curl URL)
        |
        v
fetch init for this architecture
        |
        v
exec init  --->  resolve content banks
                 official < user banks < ~/.config/init/
        |
        v
preset grid -> custom flow -> review -> tasks
        |
        v
catalog / presets / session / dotfiles from bank/
```

`bootstrap.sh` keeps the old entry point working. `install.sh` prints the new
command, and `setup.sh` still delegates to `bootstrap.sh`.

## Where the screens went

The six-step bash wizard (platform, preset, software picker, session, shell,
confirm) is retired. Its equivalent screens live in `init`:

| Old page | In init |
|---|---|
| Platform confirm and pick | Machine kind screen, then detection confirmation |
| Preset grid | Preset grid, with Custom one key away |
| Software picker | First-party and third-party lists |
| Session type, DE/WM, display manager | Session screen (desktop and laptop only) |
| Shell, profile, credit | Shell setup screen |
| Confirm installation | Review, then the live task list |

Keys and screen details are in `init`'s
[TECHNICAL.md](https://github.com/4ngel2769/init/blob/master/TECHNICAL.md).

## Bank pipeline

```text
bank/  --banktool lint-->  validated
       --banktool pack-->  bank.json + dist/bank.tar.gz + .sha256
       --release tag---->  init downloads it by ref
```

The diagram used to live in `flow.dot`. The old pages are still in git history
before the `bank-2026.12.0` release if you need the reference.
