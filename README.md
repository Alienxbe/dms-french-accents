# French Accents — DMS launcher plugin

A small [DankMaterialShell](https://github.com/AvengeMedia/DankMaterialShell) launcher plugin that lists French and Belgian accented characters (é è à ù ê â î ô û ë ï ü ç œ æ, capitals, « » ’ € °) and shows how to type each one on a US keyboard.

Each entry shows:
- the **AltGr** shortcut for the `us(altgr-intl)` layout
- the **Compose** sequence (Compose key on Right Ctrl)

## Usage

- Open the DMS launcher and type `:fr`, or bind a key (see below).
- Type to filter: `grave`, `cedille`, `trema`, `majuscule`, `euro`, `guillemet`, or a letter such as `e`.
- **Enter** copies the character. **Shift+Enter** pastes it into the focused window.

## Install

```sh
git clone <this repo> ~/.config/dms/plugins/frenchAccents
dms ipc call plugin-scan scan
dms ipc call plugins enable frenchAccents
```

Or enable it in DMS Settings → Plugins.

## Keyboard setup (niri)

The shortcuts listed by the plugin assume this keymap in `~/.config/niri/config.kdl`:

```kdl
input {
    keyboard {
        xkb {
            layout "us"
            variant "altgr-intl"
            options "compose:rctrl"
        }
    }
}
```

Optional shortcut to open the picker directly:

```kdl
binds {
    Mod+Shift+A hotkey-overlay-title="French Accents" { spawn "dms" "ipc" "call" "spotlight" "openQuery" ":fr "; }
}
```

## Files

| File | Purpose |
|---|---|
| `plugin.json` | Plugin manifest (id `frenchAccents`, trigger `:fr`) |
| `FrenchAccents.qml` | Launcher component. Edit the `accents` array to add characters. |

Each `accents` entry is `[character, AltGr route, Compose route, search keywords]`.
