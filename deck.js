// Structure that Verso markup cannot express. Keep theme-specific code in a separate function below.
document.addEventListener('DOMContentLoaded', () => {
  const slides = [...document.querySelectorAll('.slides > section')];
  slides.forEach((s, i) => {
    s.dataset.n = `${i + 1} / ${slides.length}`;
    // Give reveal.js the color that theme.css sets. It then fills the window around the slide, and Verso
    // chooses the Lean token colors for a light or a dark slide. Without this, code gets the dark-slide colors.
    s.dataset.backgroundColor = getComputedStyle(s).backgroundColor;
    // `:::steps`: every list item except the first on the slide becomes one reveal.js step.
    [...s.querySelectorAll('.steps li')].slice(1).forEach(li => li.classList.add('fragment'));
  });
  const ready = () => {
    // Below 435px reveal.js changes to a scroll view, which breaks a fixed 1280x720 layout on an upright phone.
    Reveal.configure({ scrollActivationWidth: 0 });
    Reveal.sync();
    window.updateSlides?.();  // Verso's code color script; it can run before this file
  };
  Reveal.isReady() ? ready() : Reveal.on('ready', ready);
});
