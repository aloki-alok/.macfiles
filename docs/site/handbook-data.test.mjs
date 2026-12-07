import test from 'node:test';
import assert from 'node:assert/strict';
import { prepareGuide, fileCatalog } from './handbook-data.mjs';

test('a guide keeps its instructions and section links in the published routes', () => {
  const text = '```text\nEdit → apply\n```\n\n# Setup\n\nInstall the configuration.\n\n## Apply\n\nRead [updates](changes.md#build) and [home](index.md).\n\n```sh\nprintf "[example](changes.md)"\n```\n';
  const guide = prepareGuide('setup', text, new Set(['setup', 'changes', 'index']));
  assert.equal(guide.title, 'Setup');
  assert.equal(guide.description, 'Install the configuration.');
  assert.equal(guide.content, '## Apply\n\nRead [updates](/.macfiles/changes.html#build) and [home](/.macfiles/).\n\n```sh\nprintf "[example](changes.md)"\n```\n');
  assert.throws(() => prepareGuide('setup', '# Setup\n\nLead.\n\n[Missing](absent.md)', new Set(['setup'])), /Unknown guide: absent/);
  assert.throws(() => prepareGuide('setup', 'No heading', new Set(['setup'])), /page title/);
});

test('the catalog includes every supplied source file and encodes file links', () => {
  const paths = ['home.nix', 'config/rex/Open in Rex.workflow/Contents/Info.plist', '.github/workflows/docs.yml', 'fonts/OFL.txt'];
  const files = fileCatalog(paths);
  assert.deepEqual(files.map(file => file.path), [...paths].sort());
  assert.equal(files.find(file => file.path === 'home.nix').group, 'Nix');
  assert.equal(files.find(file => file.path.startsWith('config/')).url, 'https://github.com/aloki-alok/.macfiles/blob/main/config/rex/Open%20in%20Rex.workflow/Contents/Info.plist');
  assert.throws(() => fileCatalog(['../private']), /Invalid source path/);
  assert.throws(() => fileCatalog(['/Users/ryu/.ssh/id_ed25519']), /Invalid source path/);
});
