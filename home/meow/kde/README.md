# KDE settings

Configure Plasma through its settings application first. After logging out of
the Plasma session so its files are flushed, capture the current configuration
from the repository root:

```sh
nix run .#plasma-rc2nix > /tmp/plasma-settings.nix
```

Review that output, then merge the settings you want to keep into
`settings.nix`. Prefer Plasma Manager's higher-level options where available;
use `programs.plasma.configFile` for settings that do not have a dedicated
option. The generated output can include defaults and is not a finished config.
Panel layout needs to be configured separately with Plasma Manager's panel
options.

`overrideConfig` is initially disabled so undeclared GUI settings remain
untouched. Enable it only after reviewing the settings you want to reproduce:
Plasma Manager then resets a set of KDE config files on activation and writes
the declared values back.
