# .macfiles

Apps, tools and settings for my Mac.

## What this restores

Home Manager installs user tools and links app configuration. nix-darwin applies macOS preferences and manages Homebrew apps. Rex is the everyday terminal, with a Finder action and side-by-side Git diffs through Delta.

`flake.lock` pins the Nix inputs. Homebrew apps, Herdr releases and shell plugins have separate update lifecycles. The [configuration guide](structure.md) explains which file owns each setting.

## What needs a separate backup

Private overrides, signing keys, credentials, agent instructions, sessions and app data stay outside this public repo. [Setup](setup.md) covers the prerequisites. [Recovery](recovery.md) explains what a generation rollback restores.

Maintained by [Alok Ranjan](https://alokranjan.me/).
