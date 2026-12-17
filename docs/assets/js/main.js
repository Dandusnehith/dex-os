document.documentElement.classList.remove('no-js');
const toggle = document.querySelector('#toggle');
const links = document.querySelector('#links');
toggle.hidden = false;
function setMenu(open) {
  links.classList.toggle('open', open);
  toggle.setAttribute('aria-expanded', String(open));
}
toggle.addEventListener('click', () => setMenu(!links.classList.contains('open')));
document.addEventListener('click', event => {
  if (!toggle.contains(event.target)) setMenu(false);
});
document.addEventListener('keydown', event => {
  if (event.key === 'Escape' && links.classList.contains('open')) {
    setMenu(false);
    toggle.focus();
  }
});

// Each tour item is also a direct image link without JavaScript.
const choices = document.querySelectorAll('.choice');
const preview = document.querySelector('#preview');
choices.forEach(choice => {
  choice.addEventListener('click', event => {
    if (event.ctrlKey || event.metaKey || event.shiftKey || event.altKey) return;
    event.preventDefault();
    choices.forEach(link => link.removeAttribute('aria-current'));
    choice.setAttribute('aria-current', 'true');
    preview.href = choice.href;
    const image = preview.querySelector('img');
    image.src = choice.href;
    image.alt = choice.dataset.alt;
    document.querySelector('#caption').textContent = choice.querySelector('strong').textContent;
  });
});

const platforms = document.querySelector('.platform');
if (platforms) {
  platforms.hidden = false;
  const buttons = platforms.querySelectorAll('button');
  function showCommands(platform) {
    buttons.forEach(button => {
      const active = button.dataset.platform === platform;
      button.setAttribute('aria-pressed', String(active));
      document.getElementById(button.dataset.platform).hidden = !active;
    });
  }
  buttons.forEach(button => button.addEventListener('click', () => showCommands(button.dataset.platform)));
  showCommands(/Linux/.test(navigator.platform) ? 'linux' : 'windows');
}

document.querySelectorAll('pre > code').forEach(code => {
  const button = document.createElement('button');
  button.className = 'copy';
  button.textContent = 'Copy';
  button.setAttribute('aria-live', 'polite');
  button.addEventListener('click', async () => {
    try {
      await navigator.clipboard.writeText(code.textContent);
      button.textContent = 'Copied';
    } catch {
      window.getSelection().selectAllChildren(code);
      button.textContent = 'Selected — copy manually';
    }
    setTimeout(() => { button.textContent = 'Copy'; }, 2200);
  });
  code.before(button);
});
