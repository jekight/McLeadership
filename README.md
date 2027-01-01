This is the created website for the Non-Profit organization McLeadership! This website was created using Hugo.


## Development

This site vendors [Syna v0.18.0](https://github.com/okkur/syna/releases/tag/v0.18.0)
(commit `b2b594209ffff58a4544fa15ec4d0eaccc28a259`) in `themes/syna`.

Use Hugo **0.170.1** and Dart Sass **1.108.2**, with `hugo` and `sass` on your PATH.
Netlify pins the same versions for production, deploy previews, and branch deploys.
The theme includes compiled JavaScript; Node/Webpack is only needed when changing
the theme's JavaScript source.

```sh
hugo server
hugo --destination /tmp/mcleadership-build
```

Site-specific scholarship forms live in `layouts/partials/fragments/`. The
`assets/styles/index.scss` override preserves the site's black body and contrast
text colors; compare it with the theme's entry point when upgrading again. Keep
customizations outside `themes/syna` so the vendored release can be replaced cleanly.

The 0.18.0 migration also normalized legacy front-matter dates to ISO format,
removed an unchanged legacy portfolio override, and removed the obsolete
Bootstrap 3 script injection (Syna supplies its own Bootstrap 4 assets).

Local verification covers the Hugo build and page rendering. Netlify form
submission and reCAPTCHA still require a deployed preview to verify end to end.

## Site overrides and metadata

- `layouts/partials/head.html` overrides Syna's head to use each page's description
  consistently in search and sharing metadata, with canonical URLs and a logo
  fallback for sharing images. Compare this override when updating Syna.
- `assets/styles/_scholarship-application.scss` contains shared, scoped styles for
  both scholarship forms. Their templates contain fragments rather than nested
  HTML documents; existing field names and Netlify attributes are preserved.
- The production base URL is `https://mcleadershipatl.com/`. Netlify preview and
  branch builds override it with `DEPLOY_PRIME_URL`.
- Contact and tutoring submissions use the distinct Netlify form names
  `general-contact` and `tutoring-inquiry`. After deployment, check detection and
  notification settings for both names and test submissions on Netlify. Existing
  submissions under `defaultContact` are not migrated by this source change.
