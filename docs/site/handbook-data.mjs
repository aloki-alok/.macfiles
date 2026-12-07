export const base = '/.macfiles/';
export const repository = 'https://github.com/aloki-alok/.macfiles';
export function guideUrl(id) {
  return base + (id === 'index' ? '' : `${id}.html`);
}
export function prepareGuide(id, text, known) {
  const heading = text.match(/^# (.+)$/m);
  if (!heading) throw new Error(`${id} needs a page title`);
  const afterTitle = text.slice(heading.index + heading[0].length).trim();
  const [lead] = afterTitle.split('\n\n');
  const description = lead.replace(/[`*]/g, '').replace(/\[([^\]]+)\]\([^)]+\)/g, '$1');
  const body = afterTitle.slice(lead.length).trim();
  const content = body.split(/(```[\s\S]*?```)/g).map((part, index) => index % 2 ? part : part.replace(/\]\((\w+)\.md(#[^)]*)?\)/g, (_, target, hash = '') => {
    if (!known.has(target)) throw new Error(`Unknown guide: ${target}`);
    return `](${guideUrl(target)}${hash})`;
  })).join('') + '\n';
  return { title: heading[1], description, content };
}
export function fileCatalog(paths) {
  return [...paths].sort().map(path => {
    if (path.startsWith('/') || path.split('/').some(part => ['..', '.', '.git', ''].includes(part))) throw new Error(`Invalid source path: ${path}`);
    const group = path.endsWith('.nix') || path === 'flake.lock' ? 'Nix' : path.startsWith('config/') ? 'App configuration' : path.startsWith('fonts/') ? 'Fonts' : path.startsWith('docs/') ? 'Handbook' : 'Repository';
    return { path, group, url: `${repository}/blob/main/${path.split('/').map(encodeURIComponent).join('/')}` };
  });
}
