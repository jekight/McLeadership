This is the created website for the Non-Profit organization McLeadership! This website was created using Hugo.


## Development

This site vendors [Syna v0.18.0](https://github.com/okkur/syna/releases/tag/v0.18.0)
(commit `b2b594209ffff58a4544fa15ec4d0eaccc28a259`) in `themes/syna`.

Install Hugo and use the project launcher below. It runs your installed Hugo
with Dart Sass **1.108.2**, downloading that compiler from the official Sass
release into the ignored `.tools/` directory on first use. It does not change
your system Sass installation. Syna 0.18.0 is incompatible with Sass 2
because its bundled styles still use legacy division syntax.

Netlify pins Hugo **0.170.1** and Sass **1.108.2**. Local builds have also been
verified with Homebrew Hugo **0.174.0** and the pinned Sass compiler.
The theme includes compiled JavaScript; Node/Webpack is only needed when changing
the theme's JavaScript source.

```sh
./scripts/hugo.sh server --disableFastRender
./scripts/hugo.sh --destination /tmp/mcleadership-build
```

Open http://localhost:1313 for the preview; press Ctrl+C to stop. The first
launcher run needs internet access if the pinned compiler is not cached.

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

- `layouts/partials/head.html` delegates to the site overrides in
  `layouts/partials/head/` for metadata, styles, icons, and scripts. Metadata uses
  each page's description, canonical URL, and a logo fallback. Compare these
  overrides when updating Syna.
- `assets/styles/_scholarship-application.scss` contains shared, scoped styles for
  both scholarship forms. Their templates contain fragments rather than nested
  HTML documents; existing field names and Netlify attributes are preserved.
- The production base URL is `https://mcleadershipatl.com/`. Netlify preview and
  branch builds override it with `DEPLOY_PRIME_URL`.
- Contact and tutoring submissions use the distinct Netlify form names
  `general-contact` and `tutoring-inquiry`. After deployment, check detection and
  notification settings for both names and test submissions on Netlify. Existing
  submissions under `defaultContact` are not migrated by this source change.

## Scholarship form maintenance

Field definitions live in `data/scholarships/kam4.json` and
`data/scholarships/continuing.json`. Shared partials in
`layouts/partials/scholarships/` render fields and organization groups; the
fragment templates retain each application's instructions and section order.
Keep each field's `name` unchanged to preserve Netlify submission keys. The
`id` is prefixed per form and is separate from the submission name.

First name, last name, email, school, GPA, and essay are required. Conditional
fields, including awards, financial details, and volunteer history, remain
optional. Dropdowns start with a blank choice. ZIP codes accept five digits or
ZIP+4 without losing leading zeros; phone fields use telephone inputs, and
standard personal fields include autocomplete hints. Validation is browser-side;
application completeness and eligibility still require review.

Application styling uses CSS Grid and semantic fieldsets, with a single-column
layout below 700px. Favicon URLs use the existing files under `static/images/`
and declare PNG/SVG types explicitly.
