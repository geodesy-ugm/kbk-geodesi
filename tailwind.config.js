/** Build CSS: npx tailwindcss@3 -i assets/site.src.css -o assets/site.css --minify */
module.exports = {
  darkMode: "class",
  content: ["./index.html", "./assets/app.js", "./admin/index.html", "./assets/admin.js"],
  theme: {
    extend: {
      fontFamily: {
        display: ['"Bricolage Grotesque"', '"Plus Jakarta Sans"', "system-ui", "sans-serif"],
      },
    },
  },
  plugins: [],
};
