(() => {
  const root = document.documentElement;
  const button = document.getElementById('themeToggle');
  const meta = document.querySelector('meta[name="theme-color"]');
  if (!button) return;

  function setTheme(theme, save = true) {
    const dark = theme === 'dark';
    root.dataset.theme = dark ? 'dark' : 'light';
    button.setAttribute('aria-pressed', String(dark));
    button.setAttribute('aria-label', `Switch to ${dark ? 'light' : 'dark'} mode`);
    button.title = `Switch to ${dark ? 'light' : 'dark'} mode`;
    button.innerHTML = `<i data-lucide="${dark ? 'sun' : 'moon'}"></i><span class="theme-glyph" aria-hidden="true">${dark ? '☀' : '☾'}</span><span class="theme-label">${dark ? 'Light mode' : 'Dark mode'}</span>`;
    if (meta) meta.content = dark ? '#101923' : '#f8fbfa';
    if (save) {
      try { localStorage.setItem('courseCompassTheme', dark ? 'dark' : 'light'); } catch (_) {}
    }
    if (window.lucide) window.lucide.createIcons();
  }

  button.addEventListener('click', () => {
    setTheme(root.dataset.theme === 'dark' ? 'light' : 'dark');
  });
  setTheme(root.dataset.theme || 'light', false);
})();
