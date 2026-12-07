import { defineConfig } from 'astro/config';

export default defineConfig({
  site: 'https://aloki-alok.github.io',
  base: '/.macfiles',
  srcDir: './site',
  trailingSlash: 'never',
  build: { format: 'file' },
  markdown: { syntaxHighlight: false },
});
