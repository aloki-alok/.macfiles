const root = document.documentElement;
const themeButton = document.querySelector('.theme-button');
function showTheme() {
  const next = root.dataset.theme === 'dark' ? 'light' : 'dark';
  themeButton.setAttribute('aria-label', `Switch to ${next} mode`);
  themeButton.querySelector('.theme-label').textContent = `${next === 'light' ? 'Light' : 'Dark'} mode`;
}
showTheme();
themeButton.addEventListener('click', () => {
  root.dataset.theme = root.dataset.theme === 'dark' ? 'light' : 'dark';
  try { localStorage.setItem('macfiles-theme', root.dataset.theme); } catch {}
  showTheme();
});

const menuButton = document.querySelector('.menu-button');
const chapters = document.querySelector('#chapters');
function closeMenu(restoreFocus = false) {
  const wasOpen = document.body.classList.contains('menu-open');
  document.body.classList.remove('menu-open');
  menuButton.setAttribute('aria-expanded', 'false');
  if (wasOpen && restoreFocus) menuButton.focus();
}
menuButton.addEventListener('click', () => {
  const open = document.body.classList.toggle('menu-open');
  menuButton.setAttribute('aria-expanded', String(open));
  if (open) (chapters.querySelector('[aria-current]') ?? chapters.querySelector('a')).focus();
});
document.addEventListener('pointerdown', event => {
  if (!event.target.closest('.chapters, .menu-button')) closeMenu();
});
document.addEventListener('keydown', event => {
  if (event.key === 'Escape') closeMenu(true);
});
document.querySelector('.skip').addEventListener('click', event => {
  event.preventDefault();
  const article = document.querySelector('#article');
  article.focus({ preventScroll: true });
  article.scrollIntoView();
});

function normalize(text) {
  return text.normalize('NFKD').toLowerCase().replace(/\p{M}/gu, '').replace(/[^\p{L}\p{N}]+/gu, ' ').trim();
}
const searchIndex = JSON.parse(document.querySelector('#search-index').textContent).map(entry => ({ ...entry, normalizedTitle: normalize(entry.title), normalizedText: normalize(`${entry.title} ${entry.text}`) }));
const dialog = document.querySelector('#search-dialog');
const searchInput = document.querySelector('#search-input');
const searchResults = document.querySelector('#search-results');
function search() {
  const query = normalize(searchInput.value);
  const words = query.split(' ').filter(Boolean);
  const matches = searchIndex.filter(entry => words.every(word => entry.normalizedText.includes(word)));
  matches.sort((a, b) => Number(!a.normalizedTitle.includes(query)) - Number(!b.normalizedTitle.includes(query)));
  searchResults.replaceChildren(...matches.slice(0, 20).map(entry => {
    const link = document.createElement('a');
    link.className = 'search-result';
    link.href = entry.url;
    const title = document.createElement('span');
    title.textContent = entry.title;
    const kind = document.createElement('span');
    kind.textContent = `${entry.kind} ${entry.kind === 'Guide' ? '→' : '↗'}`;
    link.append(title, kind);
    return link;
  }));
  document.querySelector('#search-status').textContent = matches.length ? (matches.length > 20 ? 'Showing the first 20 matches. Type more to narrow the search.' : `${matches.length} ${matches.length === 1 ? 'match' : 'matches'}`) : 'No matches. Try “diff”, “install” or a file name.';
}
function openSearch() {
  closeMenu();
  searchInput.value = '';
  search();
  dialog.showModal();
  searchInput.focus();
}
dialog.addEventListener('keydown', event => {
  const links = [...searchResults.querySelectorAll('a')];
  const index = links.indexOf(document.activeElement);
  if (event.key === 'ArrowDown' && links.length) {
    event.preventDefault();
    links[(index + 1) % links.length].focus();
  }
  if (event.key === 'ArrowUp' && links.length) {
    event.preventDefault();
    links[index < 0 ? links.length - 1 : (index - 1 + links.length) % links.length].focus();
  }
  if (event.key === 'Enter' && document.activeElement === searchInput && links.length) {
    event.preventDefault();
    links[0].click();
  }
});
dialog.addEventListener('click', event => {
  if (event.target !== dialog) return;
  const bounds = dialog.getBoundingClientRect();
  if (event.clientX < bounds.left || event.clientX > bounds.right || event.clientY < bounds.top || event.clientY > bounds.bottom) dialog.close();
});
document.querySelector('.search-trigger').addEventListener('click', openSearch);
document.querySelector('.close-search').addEventListener('click', () => dialog.close());
searchInput.addEventListener('input', search);
document.addEventListener('keydown', event => {
  if ((event.metaKey || event.ctrlKey) && event.key.toLowerCase() === 'k') {
    event.preventDefault();
    if (dialog.open) dialog.close();
    else openSearch();
  }
});

let toastTimer;
function showToast(message) {
  const toast = document.querySelector('.toast');
  toast.textContent = message;
  toast.classList.add('visible');
  clearTimeout(toastTimer);
  toastTimer = setTimeout(() => toast.classList.remove('visible'), 2500);
}
document.querySelectorAll('.article-body pre').forEach(pre => {
  const code = pre.querySelector('code');
  if (!code || code.classList.contains('language-text')) return;
  const wrapper = document.createElement('div');
  wrapper.className = 'command';
  const head = document.createElement('div');
  head.className = 'command-head';
  const label = document.createElement('span');
  label.textContent = code.className.replace('language-', '') || 'Code';
  const button = document.createElement('button');
  button.className = 'copy-command';
  button.textContent = 'Copy';
  const section = [...document.querySelectorAll('.article-body h2, .article-body h3')].filter(heading => heading.compareDocumentPosition(pre) & Node.DOCUMENT_POSITION_FOLLOWING).at(-1);
  button.setAttribute('aria-label', `Copy ${section?.textContent ?? 'code'}: ${code.textContent.split('\n')[0]}`);
  let resetTimer;
  button.addEventListener('click', async () => {
    clearTimeout(resetTimer);
    button.disabled = true;
    button.textContent = 'Copying…';
    try {
      await navigator.clipboard.writeText(code.textContent.trimEnd());
      button.textContent = 'Copied';
      showToast('Copied to clipboard');
    } catch {
      button.textContent = 'Copy';
      showToast('Couldn’t copy. Select the command and press ⌘C.');
    } finally {
      button.disabled = false;
      resetTimer = setTimeout(() => { button.textContent = 'Copy'; }, 1800);
    }
  });
  head.append(label, button);
  pre.replaceWith(wrapper);
  wrapper.append(head, pre);
});
document.querySelectorAll('.article-body table').forEach(table => {
  const wrapper = document.createElement('div');
  wrapper.className = 'table-scroll';
  wrapper.tabIndex = 0;
  wrapper.setAttribute('role', 'region');
  wrapper.setAttribute('aria-label', 'Scrollable reference table');
  table.replaceWith(wrapper);
  wrapper.append(table);
});

const fileQuery = document.querySelector('#file-query');
if (fileQuery) {
  const rows = [...document.querySelectorAll('[data-file]')];
  function filterFiles() {
    const words = normalize(fileQuery.value).split(' ').filter(Boolean);
    rows.forEach(row => { row.hidden = !words.every(word => normalize(row.dataset.file).includes(word)); });
    document.querySelector('#file-status').textContent = `${rows.filter(row => !row.hidden).length} of ${rows.length} files`;
  }
  fileQuery.addEventListener('input', filterFiles);
  document.querySelector('.file-filter').hidden = false;
  filterFiles();
}

const cover = document.querySelector('.cover');
if (cover && matchMedia('(pointer: fine)').matches && !matchMedia('(prefers-reduced-motion: reduce)').matches) {
  cover.addEventListener('pointermove', event => {
    const bounds = cover.getBoundingClientRect();
    cover.style.setProperty('--cast-skew', `${-42 - (event.clientX - bounds.left) / bounds.width * 10}deg`);
  });
  cover.addEventListener('pointerleave', () => cover.style.removeProperty('--cast-skew'));
}
[themeButton, menuButton, document.querySelector('.search-trigger')].forEach(button => { button.hidden = false; });
