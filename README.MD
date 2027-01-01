<div align="center">

# Lite Code (beta)

**A lightweight code editor for Linux. No Electron, built with Python and GTK.**

![Lite Code screenshot](lite-code-ui.png)

</div>

## Features

- **Editor:** tabs, syntax highlighting, file type icons, optional auto save
- **Projects:** several projects open at once, each with multiple terminals
- **Explorer:** create, rename, trash and copy paths from the right-click menu
- **Search:** command palette, go to file, search in project
- **Themes:** Dark, Light, Midnight Blue and AMOLED Black
- **Ports:** list open ports and publish them with Microsoft Dev Tunnels
- **Archives:** open zip, tar, 7z and rar files
- **Extensions:** local Python extensions, installed from a `.zip`

## Install (Debian / Ubuntu)

```bash
curl -fsSL https://mhaleedduuub.github.io/lite-code/install.sh | sh
```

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

## Writing an extension
## Extensions
Browse and share extensions: https://lite-extensions.mdthing.kdns.fr/

A `.zip` with two files at its root.

`extension.json`:

```json
{ "name": "hello", "version": "1.0" }
```

`main.py`:

```python
def activate(api):
    api.add_command("Say hello", lambda: api.message("Hello!"))
```

VS Code extensions are not compatible. Extensions have full access to
your files, so install only ones you trust.

## Notes

- Publishing a port needs a GitHub account. Anyone with the link can
  access it, so do not publish anything private.
- This is a beta. Please report bugs in Issues.

*Built with AI assistance (Claude).*
