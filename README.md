# FoodSense website

The public website for FoodSense, a private food and symptom log for iPhone that shows patterns in your own data.

- `index.html`: landing page (purpose, features, privacy, FAQ)
- `guide.html`: how to use the app, screen by screen
- `support.html`: support contact and help
- `legal/`: preliminary privacy policy, terms of use and medical disclaimer (`legal/privacy/`, `legal/terms/`, `legal/medical-disclaimer/`, the paths the app's Settings rows expect), adapted from the app repo's `docs/foodsense-legal-templates.md`; reviewed by counsel (Dec 19, 2026), with the company details and effective dates added at launch
- `styles.css`: light and dark themes that follow the browser, from the app's design tokens
- `site.js`: reveal-on-scroll (off with Reduce Motion)
- `images/`: app screenshots in light and dark (`<name>-light.jpg`, `<name>-dark.jpg`), taken on the iOS Simulator from seeded sample data, and the app icon

Static files, no build step and no third-party requests (no analytics, no web fonts, no trackers). Published with GitHub Pages from `main` at https://toddbrooks.github.io/foodsense.app.website/.

Screenshots come from the app repo's `WebsiteScreenshots` UI test. Regenerate them there, then convert with `scripts/convert-screenshots.sh <png folder>`. Today's entries are placed relative to the time of the run; outside the day, set `FOODSENSE_SCREENSHOT_TZ` (for example `Australia/Brisbane`) so Today shows a midday, and `xcrun simctl status_bar <udid> override --time 9:41` for the status bar.
