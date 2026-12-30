<!-- docs/evidence/v3-beta24/README.md -->

# V3 recipe 3 browser review

The [manifest](manifest.json) records 108 full-page images from [76608ee](https://github.com/scarver2/activeadmin-themes/commit/76608ee6d522f31ce4bf262dcbcf48d6da61555d), with ActiveAdmin 4.0.0.beta24, Rails 8.1.4.1, Tailwind 4.3.3 and Ruby 4.1.0. Compare the [390px baseline on de8ab34](before.png) with [light](390-light-matrix-index.png) and [dark](390-dark-matrix-index.png). Product names and status labels previously broke mid-word. Recipe 3 reserves room in the existing horizontal scroller. The other columns remain available by scrolling inside the table.

Chrome exercised the [matrix](../../hardening-matrix.md) using the native palette toggle, keyboard login, method-aware logout, scopes, sorting, batch selection, equality and combined numeric/date filters, validation, nested add/remove and a synthetic save. A disposable Chrome profile used 200% default zoom and reported 720 CSS pixels across a 1440px window. Coarse pointer, forced colors and reduced motion used browser emulation. The public page had no admin stylesheet. One CSS and ten JavaScript URLs returned 200 with the recorded MIME types. The console recorded expected 422 responses for invalid submissions and a missing favicon (404). No uncaught page exception was observed.

The pass labels cover the observations in each row. Review used full-page contact sheets, detailed narrow table inspection and browser measurements. Remaining review includes keyboard focus across the entire drawer sequence, all touch hit areas, native operator labels, other browser engines, physical devices, the separate Showcase consumer and human acceptance. This packet makes no WCAG conformance or historical pixel-parity claim. Recheck after changes to the host or styles.

Run from the project root with the captured source SHA.

```sh
sha=76608ee6d522f31ce4bf262dcbcf48d6da61555d
bin/evidence-check docs/evidence/v3-beta24/manifest.json "$sha"
node scripts/validate_hardening_evidence.mjs docs/evidence/v3-beta24/manifest.json "$sha"
```

—
Stan Carver II
Made in Texas 🤠
https://stancarver.com
