import { guideUrl } from './handbook-data.mjs';

export const guides = [
  { id: 'index', title: '.macfiles', legacyId: 'the-daily-setup', summary: 'Apps, tools and settings for my Mac.' },
  { id: 'setup', title: 'Setup', legacyId: 'set-up-a-mac', summary: 'Install the configuration on a Mac.', sources: ['flake.nix', 'home.nix', 'darwin.nix'] },
  { id: 'terminal', title: 'Terminal', legacyId: 'use-rex-and-the-shell', summary: 'Rex, shell shortcuts and side-by-side diffs.', sources: ['darwin.nix', 'config/zshrc', 'home.nix'] },
  { id: 'structure', title: 'Configuration', legacyId: 'who-owns-each-setting', summary: 'Find the file that owns a setting.', sources: ['home.nix', 'darwin.nix'] },
  { id: 'files', title: 'Files', summary: 'Browse every tracked source file.' },
  { id: 'changes', title: 'Updates', legacyId: 'change-and-update-the-setup', summary: 'Check, build and apply a change.', sources: ['flake.lock', 'flake.nix'] },
  { id: 'recovery', title: 'Recovery', legacyId: 'recover-a-working-setup', summary: 'Restore a working configuration.', sources: ['home.nix', 'darwin.nix'] },
  { id: 'herdr', title: 'Herdr', legacyId: 'use-herdr', summary: 'Use the optional agent layouts.', sources: ['config/herdr/settings.json', 'config/herdr/keys.json'] },
  { id: 'agents', title: 'Agent tools', legacyId: 'kage-and-kage-stack', summary: 'Connect Rex, Kage and Kage Stack.', sources: ['home.nix'] },
  { id: 'ideas', title: 'Ideas', legacyId: 'ideas-worth-trying', summary: 'Possible additions to try separately.' },
  { id: 'handbook', title: 'This handbook', legacyId: 'build-and-host-this-handbook', summary: 'Edit, build and publish the site.', sources: ['docs/package.json', '.github/workflows/docs.yml'] },
].map(guide => ({ ...guide, url: guideUrl(guide.id) }));
