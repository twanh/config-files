# Herdr Keybindings

Prefix: `Ctrl+B`

## Custom (preserved from tmux)

| Key | Action | Origin |
|---|---|---|
| `Prefix+Q` | Previous workspace | tmux `bind q previous-window` |
| `Prefix+E` | Next workspace | tmux `bind e next-window` |
| `Prefix+R` | Reload config | tmux `bind r source-file ~/.tmux.conf` |
| `Prefix+Shift+Q` | Detach | moved from `Prefix+Q` to free it for workspace nav |

## Default herdr bindings (notable)

### Pane management
| Key | Action |
|---|---|
| `Prefix+V` | Split vertical |
| `Prefix+-` (minus) | Split horizontal |
| `Prefix+X` | Close pane |
| `Prefix+Z` | Toggle zoom (fullscreen pane) |
| `Prefix+R` | Enter resize mode |

### Pane navigation
| Key | Action |
|---|---|
| `Prefix+H` | Focus pane left |
| `Prefix+J` | Focus pane down |
| `Prefix+K` | Focus pane up |
| `Prefix+L` | Focus pane right |
| `Prefix+Tab` | Cycle to next pane |
| `Prefix+Shift+Tab` | Cycle to previous pane |

### Tab management
| Key | Action |
|---|---|
| `Prefix+C` | New tab |
| `Prefix+P` | Previous tab |
| `Prefix+N` | Next tab |
| `Prefix+Shift+X` | Close tab |
| `Prefix+1..9` | Switch to tab 1-9 |

### Workspace management
| Key | Action |
|---|---|
| `Prefix+Shift+N` | New workspace |
| `Prefix+Shift+W` | Rename workspace |
| `Prefix+Shift+D` | Close workspace |
| `Prefix+W` | Workspace picker |

### General
| Key | Action |
|---|---|
| `Prefix+B` | Toggle sidebar |
| `Prefix+[` | Enter copy mode |
| `Prefix+?` | Open keybinding help |
| `Prefix+O` | Focus notification target |
| `Prefix+G` | Session navigator |
