let count = 0;
const countEl = document.getElementById("count");
document.getElementById("increment").addEventListener("click", () => {
  count++;
  countEl.textContent = count;
});
document.getElementById("decrement").addEventListener("click", () => {
  count--;
  countEl.textContent = count;
});

