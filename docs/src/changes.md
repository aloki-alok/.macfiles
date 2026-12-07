# Updates

Edit the owning file, check the configuration, then build and apply the layer you changed.

## Edit and check

1. Find the owning file in [Configuration](structure.md).
2. Edit the source. Stage new files so the flake can see them.
3. From the repo, format Nix and run the checks:

   ```sh
   nix fmt
   nix flake check
   ```

Add CLI packages to `home.packages` in `home.nix`. Add GUI apps and cask fonts to `homebrew.casks` in `darwin.nix`. Keep one installer per tool.

## Update Nix packages

For a package update, run this before the checks:

```sh
nix flake update --flake ~/.macfiles
```

A lockfile update can affect both layers. Build and apply both after updating the lockfile. For configuration edits, apply the layer you changed.

## Build the changed layer

For Home Manager:

```sh
nix build ~/.macfiles#homeConfigurations.ryu.activationPackage
```

For nix-darwin:

```sh
nix build ~/.macfiles#darwinConfigurations.maccy.system
```

## Review and apply

Review both unstaged and staged changes in Rex:

```sh
git diff
git diff --staged
```

Apply Home Manager changes:

```sh
nh home switch
```

Apply nix-darwin changes:

```sh
sudo darwin-rebuild switch --flake ~/.macfiles#maccy
```

Homebrew activation removes unlisted formulae, casks and taps. Review `darwin.nix` before any system switch.

## Verify the change

Open the affected app and check the workflow you changed. Commit the working configuration. Use [Recovery](recovery.md) if a change breaks the setup.

Homebrew apps, Herdr and zinit plugins have separate release lifecycles. A Nix lock update does not pin their versions.

`home.stateVersion` and `system.stateVersion` select compatibility defaults. Keep them unchanged during package updates.
