# .macfiles

My Mac's apps, tools and settings. Home Manager owns user configuration. nix-darwin owns macOS settings and Homebrew.

Rex is the everyday terminal, with persistent sessions, a Dock entry and Finder's **Open in Rex** action. Git uses Delta for side-by-side diffs. Herdr, iTerm2 and tmux remain available.

## Handbook

[Read the Mac handbook](https://aloki-alok.github.io/.macfiles/) for setup, daily workflows, updates and recovery.

[Browse all tracked files](https://aloki-alok.github.io/.macfiles/files.html) for the Nix sources, app configuration, fonts, guides and publishing files. Search works across guides and file names.

| I want to | Read |
|---|---|
| Set up another Mac | [Installation](docs/src/setup.md) |
| Find the owning file | [Configuration map](docs/src/structure.md) |
| Change tools or settings | [Changes and updates](docs/src/changes.md) |
| Use Rex, shell shortcuts and side-by-side diffs | [Terminal workflow](docs/src/terminal.md) |
| Use the optional Herdr layouts | [Herdr](docs/src/herdr.md) |
| Understand Kage and Kage Stack | [Agent tools](docs/src/agents.md) |
| Undo a broken change | [Recovery](docs/src/recovery.md) |
| Pick the next improvement | [Ideas worth trying](docs/src/ideas.md) |

## Work on the configuration

```sh
cd ~/.macfiles
nix fmt
nix flake check
```

Apply user changes with `nh home switch`. Apply system changes with `sudo darwin-rebuild switch --flake ~/.macfiles#maccy`.

Keep the root flat: `flake.nix`, `home.nix`, `darwin.nix`, `config/`, `fonts/`, and `docs/`. `flake.lock` pins Nix inputs. Homebrew apps, Herdr and shell plugins update separately.

This repo is public. Private overrides, credentials and runtime state stay outside it. Homebrew activation removes unlisted packages. Review `darwin.nix` before switching.

The repo records the managed setup, including Rex and Delta. A fresh Mac also needs the prerequisites and machine-specific edits in the installation guide. Restore private keys, local overrides, agent instructions and app data from a separate backup.
