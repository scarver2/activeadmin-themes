<!-- docs/atari-st.md -->

# Atari ST GEM

## Visual reference

[Meet GEM Desktop, Antic, August 1985](https://www.atarimagazines.com/v4n4/gem.php)

The early ST desktop pairs a menu strip with framed disk windows, a diamond in the title rail and textured scroll tracks. Translate that hierarchy into a green desktop, a left drive column and a white directory with a monospaced information line. Leave scrolling to the browser.

## Integration

Use the `atari_st` theme key and set `data-activeadmin-theme="atari_st"` on the host body. The host maps its own semantic markup to the 24 [Heritage roles](theme-compositions.md). Follow the [installer guide](installer.md) and import `active_admin_atari_st.css` explicitly.

All decoration uses original CSS geometry and system fonts. The recipe contains no copied artwork, ROM assets, logos or emulator. Native links, labels, table semantics, focus and form submission stay with the host. Verify both desktop and narrow layouts, local table scrolling, reduced motion, forced colors and operation without JavaScript.

—
Stan Carver II
Made in Texas 🤠
https://stancarver.com
