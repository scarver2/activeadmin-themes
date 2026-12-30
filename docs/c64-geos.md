<!-- docs/c64-geos.md -->

# Commodore 64 GEOS

## Visual reference

[GEOS User’s Manual 1.2, deskTop screen](https://files.commodore.software/reference-material/manuals/commodore-64-manuals/software-manuals/geos-users-manual-v1.2.pdf#page=50)

The GEOS disk notepad frames a directory as a sheet of paper. Use its compact command strip, file count, folded corner and right-hand device lane to organize navigation, account records and a filter panel. The blue and cyan palette is an interpretation for modern displays.

## Integration

Use the `c64_geos` theme key and set `data-activeadmin-theme="c64_geos"` on the host body. The host maps its own semantic markup to the 24 [Heritage roles](theme-compositions.md). Follow the [installer guide](installer.md) and import `active_admin_c64_geos.css` explicitly.

All decoration uses original CSS geometry and system fonts. The recipe contains no copied artwork, ROM assets, logos or emulator. Native links, labels, table semantics, focus and form submission stay with the host. Verify both desktop and narrow layouts, local table scrolling, reduced motion, forced colors and operation without JavaScript.

## Showcase examples

The separate [Showcase consumer](https://github.com/scarver2/activeadmin-react-showcase/commit/431cea466b961c3b85ee44ae69702f94dd99df28) installed the exact stylesheet from [Themes 152195d](https://github.com/scarver2/activeadmin-themes/commit/152195dc78482d0cd11757a318cc5508d0a1fc68). Chrome on macOS rendered six synthetic accounts with Ruby 4.1.0, Rails 8.1.4.1, ActiveAdmin beta24, Tailwind 4.3.3 and activeadmin-react 0.4.0. Only Showcase depends on React.

| Viewport | JavaScript enabled | JavaScript disabled |
| --- | --- | --- |
| 1440 × 1000 | [Desktop](evidence/c64-geos/c64_geos-1440-js.png) | [Desktop fallback](evidence/c64-geos/c64_geos-1440-no-js.png) |
| 390 × 1000 | [Narrow](evidence/c64-geos/c64_geos-390-js.png) | [Narrow fallback](evidence/c64-geos/c64_geos-390-no-js.png) |

The launcher column becomes a row above the account window on narrow screens. The records scroll within the table region. Without JavaScript, the shared narrow host header partly covers the breadcrumb above the study. Filter, reset and keyboard submission worked in all four cases.

—
Stan Carver II
Made in Texas 🤠
https://stancarver.com
