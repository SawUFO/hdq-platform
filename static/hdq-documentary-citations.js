(() => {
  const body = document.querySelector('.article-wrap--advisor .article-body');
  if (!body) return;

  let trigger, card, closeTimer, suppressedFocus, pointerTrigger;
  let pinned = false;
  const hover = window.matchMedia('(any-hover: hover)');
  const triggers = body.querySelectorAll('a[data-hdq-source]');
  const findTrigger = target => target.closest('a[data-hdq-source]');

  function position() {
    const rect = trigger.getBoundingClientRect();
    const margin = 12;
    card.style.left = Math.max(margin, Math.min(rect.left, document.documentElement.clientWidth - card.offsetWidth - margin)) + 'px';
    const above = rect.top - card.offsetHeight - 6;
    const below = rect.bottom + 6;
    const top = below + card.offsetHeight <= window.innerHeight - margin ? below : above;
    card.style.top = Math.max(margin, top) + 'px';
  }

  function close(restoreFocus = false) {
    clearTimeout(closeTimer);
    if (!card) return;
    const previous = trigger;
    if (restoreFocus) {
      suppressedFocus = previous;
      previous.focus({ preventScroll: true });
      suppressedFocus = undefined;
    }
    card.remove();
    previous.setAttribute('aria-expanded', 'false');
    previous.removeAttribute('aria-controls');
    card = trigger = undefined;
    pinned = false;
  }

  function open(link, pin = false) {
    clearTimeout(closeTimer);
    if (trigger === link) {
      pinned ||= pin;
      return;
    }
    close();
    const template = link.nextElementSibling;
    if (!template?.matches('template[data-hdq-source-card]')) return;
    card = template.content.firstElementChild.cloneNode(true);
    card.id = link.dataset.hdqSource;
    link.after(card);
    trigger = link;
    pinned = pin;
    link.setAttribute('aria-expanded', 'true');
    link.setAttribute('aria-controls', card.id);
    position();
  }

  function hideIfUnengaged() {
    clearTimeout(closeTimer);
    closeTimer = setTimeout(() => {
      if (card && !pinned && !trigger.matches(':focus, :hover') && !card.matches(':focus-within, :hover')) close();
    }, 220);
  }

  for (const [index, link] of triggers.entries()) {
    link.setAttribute('aria-expanded', 'false');
    link.dataset.hdqSource = 'hdq-source-card-' + (index + 1);
    link.addEventListener('pointerenter', event => {
      if (hover.matches && event.pointerType !== 'touch' && !pinned && !card?.matches(':focus-within')) open(link);
    });
    link.addEventListener('pointerleave', hideIfUnengaged);
  }

  body.addEventListener('pointerdown', event => { pointerTrigger = findTrigger(event.target); });
  body.addEventListener('focusin', event => {
    const link = findTrigger(event.target);
    if (link && suppressedFocus !== link && pointerTrigger !== link) open(link);
  });
  body.addEventListener('focusout', hideIfUnengaged);
  body.addEventListener('pointerout', event => {
    if (card?.contains(event.target) && !card.contains(event.relatedTarget)) hideIfUnengaged();
  });
  body.addEventListener('click', event => {
    const link = findTrigger(event.target);
    pointerTrigger = undefined;
    if (event.target.closest('[data-hdq-source-close]')) {
      close(card?.contains(document.activeElement));
      return;
    }
    if (!link || event.ctrlKey || event.metaKey || event.shiftKey || event.altKey) return;
    event.preventDefault();
    if (trigger === link && pinned) close();
    else open(link, true);
  });
  document.addEventListener('pointerdown', event => {
    if (!trigger?.contains(event.target) && !card?.contains(event.target)) close();
    pointerTrigger = findTrigger(event.target);
  }, true);
  document.addEventListener('keydown', event => {
    pointerTrigger = undefined;
    if (!card || event.key !== 'Escape') return;
    event.preventDefault();
    event.stopImmediatePropagation();
    close(card.contains(document.activeElement));
  }, true);
  function reposition() {
    if (!trigger) return;
    const rect = trigger.getBoundingClientRect();
    if (rect.bottom < 0 || rect.top > window.innerHeight) close();
    else position();
  }
  window.addEventListener('scroll', reposition, { passive: true });
  window.addEventListener('resize', reposition);
})();
