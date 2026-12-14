// Dijalankan di <head> sebelum halaman digambar, agar tidak ada kilatan warna saat memuat.
// Urutan: pilihan pengunjung (localStorage) → pengaturan perangkat (prefers-color-scheme).
(function () {
  var t = null;
  try {
    t = localStorage.getItem("kbk-theme");
  } catch (e) {}
  if (t !== "dark" && t !== "light") {
    t = window.matchMedia && window.matchMedia("(prefers-color-scheme: dark)").matches ? "dark" : "light";
  }
  if (t === "dark") document.documentElement.classList.add("dark");
})();
