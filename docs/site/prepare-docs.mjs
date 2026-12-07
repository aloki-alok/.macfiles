import { mkdir, readdir, readFile, rm, writeFile } from 'node:fs/promises';
import { execFileSync } from 'node:child_process';
import { prepareGuide, fileCatalog } from './handbook-data.mjs';

const source = new URL('../src/', import.meta.url);
const destination = new URL('../.generated/docs/', import.meta.url);
const names = (await readdir(source)).filter(name => name.endsWith('.md') && name !== 'SUMMARY.md').sort();
const known = new Set(names.map(name => name.slice(0, -3)));

await rm(destination, { recursive: true, force: true });
await mkdir(destination, { recursive: true });

for (const name of names) {
  const { title, description, content } = prepareGuide(name.slice(0, -3), await readFile(new URL(name, source), 'utf8'), known);
  await writeFile(new URL(name, destination), `---\ntitle: ${JSON.stringify(title)}\ndescription: ${JSON.stringify(description)}\n---\n\n${content}`);
}

const paths = process.env.MACFILES_SOURCE_FILES
  ? JSON.parse(await readFile(process.env.MACFILES_SOURCE_FILES, 'utf8'))
  : execFileSync('git', ['ls-files', '-z'], { cwd: new URL('../../', import.meta.url), encoding: 'utf8' }).split('\0').filter(Boolean);
await writeFile(new URL('../.generated/files.json', import.meta.url), JSON.stringify(fileCatalog(paths)));
