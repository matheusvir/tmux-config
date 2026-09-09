## Installation

Quick and non-interactive setup via `install.sh`.

### Requirements

- `tmux`
- `git`
- `bash`

### Quick Install

```bash
git clone https://github.com/matheusvir/tmux-config.git
cd tmux-config
chmod +x install.sh
./install.sh
```

If you already have the repository cloned:

```bash
bash install.sh
```

One-liner without cloning (via curl):

```bash
curl -fsSL https://raw.githubusercontent.com/matheusvir/tmux-config/main/install.sh | bash
```

Or with wget:

```bash
wget -qO- https://raw.githubusercontent.com/matheusvir/tmux-config/main/install.sh | bash
```

### What it does

- Copies `.tmux.conf` to `~/.tmux.conf`
- Installs TPM (`tmux-plugins/tpm`) if missing
- Installs/updates all plugins non-interactively: `tpm`, `tmux-sensible`, `tmux2k`, `tmux-yank`, `tmux-resurrect`, `tmux-continuum`
- Reloads tmux config (`tmux source-file ~/.tmux.conf`)
- Only outputs `Installation completed successfully.` on success (silent otherwise)

---

## Tmux Keybinds Reference

Reference for tmux keyboard shortcuts with the custom configuration.

---

## Prefix Key

- **`Ctrl+a`** - [CUSTOM] Prefix (all commands below require pressing the prefix first)

---

## Sessions

| Keybind | Description |
|---------|-------------|
| `Prefix + d` | Detach from current session |
| `Prefix + s` | List all sessions |
| `Prefix + $` | Rename current session |
| `Prefix + (` | Switch to previous session |
| `Prefix + )` | Switch to next session |
| `Alt+Left` | [CUSTOM] Switch to previous client |
| `Alt+Right` | [CUSTOM] Switch to next client |
| `Alt+Up` | [CUSTOM] Switch to previous client |
| `Alt+Down` | [CUSTOM] Switch to next client |

---

## Windows

| Keybind | Description |
|---------|-------------|
| `Prefix + x` | [CUSTOM] Create a new window (keeps current working directory) |
| `Prefix + c` | [CUSTOM] Create a new window in the default tmux directory (`~`) |
| `Prefix + ,` | Rename current window |
| `Prefix + &` | Close current window (asks for confirmation) |
| `Prefix + n` | Go to next window |
| `Prefix + p` | Go to previous window |
| `Prefix + 0-9` | Switch to window by number |
| `Prefix + w` | List all windows |
| `Shift+Left` | [CUSTOM] Previous window |
| `Shift+Right` | [CUSTOM] Next window |
| `Alt+H` | [CUSTOM] Previous window |
| `Alt+L` | [CUSTOM] Next window |

---

## Panes

| Keybind | Description |
|---------|-------------|
| `Prefix + -` | [CUSTOM] Split vertically (creates a pane below, keeps current working directory) |
| `Prefix + +` | [CUSTOM] Split horizontally (creates a pane to the right, keeps current working directory) |
| `Prefix + z` | Toggle zoom on current pane |
| `Prefix + !` | Convert pane into a window |
| `Prefix + {` | Swap pane with previous pane |
| `Prefix + }` | Swap pane with next pane |
| `Prefix + o` | Go to next pane |
| `Prefix + ;` | Switch to last used pane |
| `Prefix + q` | Show pane numbers (type a number to jump) |
| `Prefix + h` | [CUSTOM] Navigate left |
| `Prefix + j` | [CUSTOM] Navigate down |
| `Prefix + k` | [CUSTOM] Navigate up |
| `Prefix + l` | [CUSTOM] Navigate right |
| `Prefix + Arrow Keys` | [CUSTOM] Navigate between panes |
| `Alt+h` | [CUSTOM] Navigate left (no prefix) |
| `Alt+j` | [CUSTOM] Navigate down (no prefix) |
| `Alt+k` | [CUSTOM] Navigate up (no prefix) |
| `Alt+l` | [CUSTOM] Navigate right (no prefix) |
| `Prefix + Space` | Cycle through predefined layouts |

---

## Copy Mode (Vi Style)

| Keybind | Description |
|---------|-------------|
| `Prefix + [` | Enter copy mode (navigation) |
| `q` | Exit copy mode |
| `v` | [CUSTOM] Start visual selection |
| `Ctrl+v` | [CUSTOM] Toggle rectangle selection |
| `y` | Copy selection to clipboard (tmux-yank) |
| `h/j/k/l` | Navigate (left/down/up/right) |
| `Ctrl+u` | Scroll half page up |
| `Ctrl+d` | Scroll half page down |
| `g` | Go to beginning of history |
| `G` | Go to end of history |
| `/` | Search forward |
| `?` | Search backward |
| `n` | Next search result |
| `N` | Previous search result |

---

## Session Persistence (Resurrect and Continuum)

| Keybind | Description |
|---------|-------------|
| `Prefix + Ctrl+s` | Manually save session (tmux-resurrect) |
| `Prefix + Ctrl+r` | Manually restore session (tmux-resurrect) |
| Auto-save | Every 15 minutes (tmux-continuum) |
| Auto-restore | When tmux server starts (tmux-continuum) |

---

## TPM (Plugin Manager)

| Keybind | Description |
|---------|-------------|
| `Prefix + I` | Install new plugins (capital I) |
| `Prefix + U` | Update plugins (capital U) |
| `Prefix + Alt+u` | Remove unlisted plugins |

---

## Installed Plugins

1. **tpm** - Tmux Plugin Manager
2. **tmux-sensible** - Sensible default settings for tmux
3. **tmux2k** - Status bar theme
4. **tmux-yank** - Copy to system clipboard
5. **tmux-resurrect** - Save and restore tmux sessions
6. **tmux-continuum** - Automatic session saving and restoration

---

## Configuration Notes

- **Prefix:** `Ctrl+a` (remapped from the default `Ctrl+b`)
- **Mouse:** Enabled (`set -g mouse on`)
- **Mode:** Vi keybindings in copy mode (`mode-keys vi`)
- **Copy mode style:** Reverse (`mode-style 'reverse'`)
- **Auto-renumber:** Windows are automatically renumbered when one is closed
- **Truecolor:** Enabled for xterm (`terminal-overrides ",xterm*:Tc"`)
- **Pane contents:** Captured on session save (`@resurrect-capture-pane-contents 'on'`)
- **Session restore:** Automatic on tmux server start (`@continuum-restore 'on'`)
- **Auto-save interval:** Every 15 minutes (`@continuum-save-interval '15'`)
- **Theme:** tmux2k with icons only; left status: session, cwd, git; right status: time (`%d/%m %H:%M`)

---

## Quick Tips

### Starting Tmux

```bash
tmux                     # Start new session
tmux new -s mysession    # Start named session
tmux attach              # Attach to last session
tmux attach -t mysession # Attach to named session
tmux ls                  # List all sessions
tmux kill-session -t mysession  # Kill named session
```

### Common Workflows

**Split and Navigate:**
1. `Prefix + -` - Split vertically (pane below)
2. `Prefix + +` - Split horizontally (pane to the right)
3. `Prefix + h/j/k/l` - Navigate between panes

**Copy Text:**
1. `Prefix + [` - Enter copy mode
2. `v` - Start selection
3. Move with `h/j/k/l`
4. `y` - Copy to system clipboard

**Session Persistence:**
1. `Prefix + Ctrl+s` - Manually save session
2. `Prefix + Ctrl+r` - Manually restore session
3. Sessions are automatically saved every 15 minutes
4. Sessions restore automatically on tmux server start

---

## Useful Links

- [Tmux GitHub](https://github.com/tmux/tmux)
- [TPM GitHub](https://github.com/tmux-plugins/tpm)
- [tmux-resurrect](https://github.com/tmux-plugins/tmux-resurrect)
- [tmux-continuum](https://github.com/tmux-plugins/tmux-continuum)
- [tmux2k](https://github.com/2kabhishek/tmux2k)
- [tmux-yank](https://github.com/tmux-plugins/tmux-yank)

---

**Last Updated:** Generated from the `.tmux.conf` configuration
