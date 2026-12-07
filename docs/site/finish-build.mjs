import { mkdir, writeFile } from 'node:fs/promises';
import { guides } from './navigation.mjs';
import { base } from './handbook-data.mjs';

const redirects = [
  ...guides.map(guide => [`v/docs/${guide.id === 'index' ? '' : `${guide.id}/`}index.html`, guide.url]),
  ['v/companion/index.html', base],
  ['print.html', base],
];
for (const [path, target] of redirects) {
  const file = new URL(`../dist/${path}`, import.meta.url);
  await mkdir(new URL('.', file), { recursive: true });
  await writeFile(file, `<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="robots" content="noindex"><link rel="canonical" href="https://aloki-alok.github.io${target}"><title>Guide moved</title><script>location.replace(${JSON.stringify(target)} + location.hash)</script><meta http-equiv="refresh" content="0; url=${target}"></head><body><a href="${target}">Open the handbook</a></body></html>\n`);
}
await writeFile(new URL('../dist/.nojekyll', import.meta.url), '');
