<div align="center">

# Lite Code (beta)

**A lightweight code editor for Linux. No Electron, built with Python and GTK.**

![Lite Code screenshot](lite-code-ui.png)

[Extensions store](https://lite-extensions.mdthing.kdns.fr/)

</div>

## Features

- **Editor:** tabs, syntax highlighting, file type icons, optional auto save
- **Projects:** several projects at once, each with multiple terminals
- **Explorer:** create, rename, trash and copy paths from the right-click menu
- **Search:** command palette, go to file, search in project
- **Themes:** Dark, Light, Midnight Blue and AMOLED Black
- **Languages:** English and Arabic (some messages are still in English)
- **Ports:** list open ports and publish them with Microsoft Dev Tunnels
- **Archives:** open zip, tar, 7z and rar files
- **Extensions:** install from the built-in store, a link or a `.zip`

## Install

```bash
curl -fsSL https://mhaleedduuub.github.io/lite-code/install.sh | sh
```

## Supported systems

| System | Status |
|---|---|
| Ubuntu, Debian, Kali, Mint, Pop!_OS | Supported |
| Arch Linux | Experimental, Supported |
| Fedora | No package yet |
| Windows, macOS, Android, iOS | Not supported |

A graphical desktop is required (local, VNC or RDP).

## Updating

- **Debian based:** `sudo apt update && sudo apt upgrade`
- **Arch:** run the install command again

## Shortcuts

| Keys | Action |
|---|---|
| Ctrl+Shift+P | Command palette |
| Ctrl+P | Go to file |
| Ctrl+Shift+F | Search in project |
| Ctrl+F | Find in file |
| Ctrl+G | Go to line |
| Ctrl+S | Save |
| Ctrl+B | Toggle explorer |
| Ctrl+J | Toggle terminal |
| Ctrl+Shift+` | New terminal |
| Ctrl+, | Settings |

## Publishing a port

1. Open **Ports**, type the port number and press **Publish**.
2. The first time, a page opens at `127.0.0.1:33657` with a device code.
3. Enter the code on GitHub and authorize.

Anyone with the link can access the port, so do not publish anything private.
The automatic Dev Tunnels download supports x64 only.

## Extensions

Open **Extensions > Browse store** and press **Install**.

To write one, make a `.zip` with two files at its root.

`extension.json`:

```json
{ "name": "hello", "version": "1.0", "description": "Says hello" }
```

`main.py`:

```python
def activate(api):
    api.add_command("Say hello", lambda: api.message("Hello!"))
```

Upload it at the [store](https://lite-extensions.mdthing.kdns.fr/).
Every upload is reviewed before it is published.

VS Code extensions are not compatible. Extensions have full access to
your files, so install only ones you trust.

## Feedback

This is a beta. Please report bugs in
[Issues](https://github.com/MHAleedduuub/lite-code/issues).

*Built with AI assistance (Claude).*
