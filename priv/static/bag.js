const bag = document.querySelector('.bag');

function flashImpact(x, y) {
  const mark = document.createElement('span');
  mark.className = 'impact';
  mark.setAttribute('aria-hidden', 'true');
  mark.style.left = `${x * 100}%`;
  mark.style.top = `${y * 100}%`;
  mark.addEventListener('animationend', () => mark.remove(), { once: true });
  bag.append(mark);
}

bag.addEventListener('pointerdown', (event) => {
  if (event.button !== 0) return;

  const bounds = bag.getBoundingClientRect();
  flashImpact(
    (event.clientX - bounds.left) / bounds.width,
    (event.clientY - bounds.top) / bounds.height,
  );
});

bag.addEventListener('click', (event) => {
  if (event.detail === 0) flashImpact(0.5, 0.5);
});
