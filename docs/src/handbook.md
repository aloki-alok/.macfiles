# This handbook

Edit the Markdown guides, build the static site with Nix and publish through GitHub Pages.

## Edit and build

1. Edit the guides in `docs/src`. When adding a guide, add its navigation entry in `docs/site/navigation.mjs` and its source link in `SUMMARY.md`.
2. Stage new files, then build:

   ```sh
   nix build ~/.macfiles#docs
   ```

The same Markdown supplies the page content and search index. The file catalog is generated from tracked source paths. It links to GitHub without copying local file contents.

## Preview locally

1. Start the local preview:

   ```sh
   nix run ~/.macfiles#docs
   ```

2. Open the address printed by the command. Check search, links, phone width and both color themes.
3. Stop the preview with Ctrl+C. Restart after source changes to build the new version.

The preview binds to the loopback interface. It starts no login service. The built files need no application server or database.

For frontend development, run `npm ci` and `npm run dev` inside `docs`. Restart the development server after changing source Markdown or tracked file names.

## Check the site

`nix flake check` builds the handbook alongside the Herdr checks. The handbook build runs the content preparation tests. Missing guide titles, broken guide references and missing navigation entries fail the build.

The npm lockfile pins Astro. Nix pins its dependency cache. Search, themes, the guide menu and copy buttons run in the browser. Guide content and file links remain readable without JavaScript.

## Publish the handbook

<span id="review-the-documentation-preview"></span>

[The published handbook](https://aloki-alok.github.io/.macfiles/) uses the approved cobalt cover, pixel lettering and lime tools note.

Every push and pull request builds the site through `.github/workflows/docs.yml`. Only successful builds on `main` deploy to GitHub Pages. A failed build leaves the last successful deployment live.

Existing guide addresses keep their `.html` routes. Earlier previews at `v/docs` and `v/companion` redirect to the published site.

The source repo and handbook are public. Keep credentials, private overrides and runtime state outside both.
