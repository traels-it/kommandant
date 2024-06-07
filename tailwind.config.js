module.exports = {
  prefix: "kommandant-",
  content: [
    './public/*.html',
    './app/helpers/kommandant/**/*.rb',
    './app/javascript/kommandant/**/*.js',
    './app/views/kommandant/**/*.{erb,haml,html,slim}',
    './app/views/layouts/**/*.{erb,haml,html,slim}',
  ],
  theme: {
    extend: {}
  },
  plugins: [
    require('@tailwindcss/aspect-ratio'),
    require('@tailwindcss/typography'),
  ],
  corePlugins: {
    preflight: false,
  }
}
