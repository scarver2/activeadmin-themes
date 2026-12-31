<!-- docs/evidence/213cc55/README.md -->

# V3 review on 213cc55

Source [213cc554](https://github.com/scarver2/activeadmin-themes/commit/213cc554ca2bd564b73028c0a40b23459a90c706) uses ActiveAdmin 4.0.0.beta24, Rails 8.1.4.1, Ruby 4.1.0 and Tailwind 4.3.3. See the [3.5.2 source comparison](../../visual-reference-map.md) for the historical reference and the [matrix](../../hardening-matrix.md) for interaction steps. The fixture has 45 synthetic products. Manifest rows include the route, state, viewport, palette, browser zoom and SHA-256 of each full-page screenshot.

| Capture set | Scope | Result |
| --- | --- | --- |
| [Chrome native](native/manifest.json) | 80 cases at 390, 768, 1024 and 1440px | The long query exceeds the viewport at every width in both palettes. |
| [Chrome V3](v3/manifest.json) | Same 80 plus 16 interaction, six preference and six zoom cases | No page overflow. The wide data table scrolls inside its container. |
| [Firefox](firefox/manifest.json) and [WebKit](webkit/manifest.json) | 40 V3 cases per engine at 390 and 1440px | No page overflow. |

The native comparison uses the same host, markup, Tailwind scan and plugin. The browser substituted CSS compiled without the recipe import. Compare the [native long filter](native/390-light-matrix-long.png) with [V3](v3/390-light-matrix-long.png). Contact-sheet review and width checks cover the recorded cases only. Chrome used a fresh profile at 200% default zoom with a measured 720px CSS viewport in a 1440px window. Touch, forced colors and reduced motion used emulation. Physical phones, tablets, desktop Safari and assistive technology remain untested.

## Interaction findings

- In Chrome, keyboard login and method-aware logout worked. At 390px, Enter opened navigation. Tab traversed the palette and user buttons before Dashboard, Feedback and Products in both native and V3. Escape closed the drawer and returned focus to its toggle in the tested sequence. Focus does not enter the drawer directly.
- Sorting, row selection and deselection, Select All, batch menu, Ready scope, page two, equality filtering, clearing and combined status, date and quantity filters worked. The combined filter returned two rows. Invalid submissions showed validation. One keyboard activation added exactly one nested row and removal returned the count to zero in both layouts. Synthetic edit saved successfully.
- In both native and V3 at 390 and 1440px, the sampled batch checkbox, operator selects and date bounds lacked associated labels and explicit ARIA names. The status select had a label. Preserve these framework findings for upstream review. V3 coarse-pointer emulation measured 44px-high filter and form actions, a 16px batch checkbox and a 44px-high label for the featured checkbox. Do not infer universal touch accessibility.
- Chrome loaded one CSS and ten JavaScript URLs with HTTP 200 and expected MIME types. One module entry was observed per admin document. No duplicate nested insertion or page exception was observed. The public root had no admin stylesheet. Negative tests returned 422 as expected and the host favicon returned 404.

## Consumer and verification

[Showcase b840244](https://github.com/scarver2/activeadmin-react-showcase/commit/b84024404ad29df719885a9776f0811105177bf7) uses Themes 0.2.0 pinned to 152195d, the same V3 recipe bytes, activeadmin-react 0.4.0 and the framework versions above. Local RSpec passed 829 examples including byte equality. Eleven Chrome cases passed. Compare [desktop light](v3-accounts-1440-light.png), [desktop dark](v3-accounts-1440-dark.png), [mobile light](v3-accounts-390-light.png) and [mobile dark](v3-accounts-390-dark.png).

Themes passed 270 examples with 100% line and branch coverage, 104 linted files, RBS, audit, gem build and host asset compilation. The [clean container job](https://github.com/scarver2/activeadmin-themes/actions/runs/52989925370/job/164069657174) verified the same source on GitHub. Run these integrity checks from the repository root.

```sh
sha=213cc554ca2bd564b73028c0a40b23459a90c706
for manifest in docs/evidence/213cc55/*/manifest.json; do
  mise exec -- bin/evidence-check "$manifest" "$sha"
done
node scripts/validate_hardening_evidence.mjs docs/evidence/213cc55/v3/manifest.json "$sha"
```

Human acceptance of this source and evidence remains separate from automated validation. No Rodeo adoption or release is included.

—
Stan Carver II
Made in Texas 🤠
https://stancarver.com
