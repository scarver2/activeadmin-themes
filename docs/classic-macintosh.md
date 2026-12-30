<!-- docs/classic-macintosh.md -->

# Classic Macintosh studies

Both studies use the [Heritage composition contract](theme-compositions.md). Install one using the [recipe installer](installer.md), import its stylesheet and set the matching body attribute on the intended route. Use the selected theme’s `composition.class_for` to map real markup to the 24 roles. Each recipe has its own skin, slots, ordered manifest and CSS. Neither needs the other installed.

## Macintosh Mono · Finder 1.1g, 1984

Use the key and body value `macintosh_mono`. The [1984 Finder illustration](https://vintageapple.org/macbooks/pdf/Mac_Work_Mac_Play_1984.pdf#page=28) identifies version 1.1g. [Apple’s Macintosh 128K specifications](https://support.apple.com/en-gu/112190) establish the original hardware context. The study takes its black and white menu hierarchy, stippled desktop and compact ruled window titles from this early period.

The desktop uses a two-pixel CSS check. Solid white labels keep text separate from the pattern. A double frame distinguishes the controls, short black rules flank the title and reverse video marks interaction. Forms use modern system type and native controls. The baseline stays monochrome in both host palettes.

## Macintosh Color · System 7.5, 1994

Use the key and body value `macintosh_color`. [The System 7.5 Book (1994)](https://vintageapple.org/macbooks/pdf/The_System_7.5_Book_1994.pdf#page=122) anchors the release. Apple’s [Use of Color in Windows](https://dev.os9.ca/techpubs/mac/HIGuidelines/HIGuidelines-111.html) and [The Active Window](https://dev.os9.ca/techpubs/mac/HIGuidelines/HIGuidelines-114.html) describe the gray title stripes and frame hierarchy.

Gray paired rules, recessed list and select wells, raised column headers and a receding control panel distinguish this workspace. The teal desktop and deep blue interaction color are interpretive choices. The design excludes later Mac OS 8 Platinum chrome.

## Ownership and verification

Original CSS draws every decoration. No Apple images, resources, logos, fonts, code or system behaviors ship with either recipe. The host owns links, keyboard behavior, form submission and account data. Each table scrolls locally, windows stack at narrow widths and focus uses a separate outline. Both include forced-color and reduced-motion rules.

Package tests install both studies outside the checkout and compare all bytes. Acceptance of [#44](https://github.com/scarver2/activeadmin-themes/issues/44) and [#45](https://github.com/scarver2/activeadmin-themes/issues/45) also requires an independent Showcase consumer, installed-source equality, desktop and narrow review, and JavaScript-disabled evidence.

## Showcase screenshots

The isolated Showcase consumer at `16ae5c4` used Themes `d7d7c3a`, ActiveAdmin beta24 (Ruby and npm), Rails 8.1.4.1 and Tailwind 4.3.3. Chrome 159 on macOS captured six synthetic accounts at a viewport height of 1000px. The narrow layout stacks the controls and scrolls the table locally. Without JavaScript, the narrow host header overlaps part of the breadcrumb.

| Theme | Desktop | Narrow | Desktop without JS | Narrow without JS |
| --- | --- | --- | --- | --- |
| Mono | [1440px](evidence/classic-macintosh/macintosh_mono-1440-js.png) | [390px](evidence/classic-macintosh/macintosh_mono-390-js.png) | [1440px](evidence/classic-macintosh/macintosh_mono-1440-no-js.png) | [390px](evidence/classic-macintosh/macintosh_mono-390-no-js.png) |
| Color | [1440px](evidence/classic-macintosh/macintosh_color-1440-js.png) | [390px](evidence/classic-macintosh/macintosh_color-390-js.png) | [1440px](evidence/classic-macintosh/macintosh_color-1440-no-js.png) | [390px](evidence/classic-macintosh/macintosh_color-390-no-js.png) |

—
Stan Carver II
Made in Texas 🤠
https://stancarver.com
