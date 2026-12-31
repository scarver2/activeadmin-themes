<!-- AGENTS.md -->

# Repository Instructions

This repository follows Stan Carver II's machine-wide development policy. Keep changes focused on the `activeadmin-themes` RubyGem and preserve its explicit recipe boundary:

- loading the gem must never restyle or mutate a host application;
- installed recipe files become visible, application-owned source;
- themes own presentation, not ActiveAdmin behavior;
- `activeadmin-react` must not become a dependency;
- visual claims require host and screenshot evidence.

Use Ruby through mise, RSpec for tests, `master` as the default branch, focused pull requests, and Conventional Commits.

## Theme pull requests

For every theme PR, generate example screenshots from the running test host or
Showcase using only synthetic data. Capture each theme at desktop and narrow
widths. Include both palettes when supported, before and after views for visual
fixes, and a JavaScript-disabled view for Heritage studies.

Commit the PNGs under `docs/evidence`. Embed representative images directly
in the PR description under `## Example screenshots` with descriptive alt text,
the theme name, viewport width and state. Use URLs pinned to the commit that
contains the captures. Link the remaining evidence, record the tested source
and host versions, and verify that the embedded URLs serve the expected PNGs.
Refresh captures after visual changes and before marking a draft ready.
A link to a directory alone is insufficient.

—
Stan Carver II
Made in Texas 🤠
https://stancarver.com
