# Paros

An Omarchy theme in black ink on marble: warm near-black windows, marble-white
text and Vantablack greys, over animated halftone prints of a Greek temple
above the Aegean. It is built on [Dos Moos](https://github.com/cempack/omarchy-dos-moos-theme),
so it keeps everything Dos Moos does (rounded windows, soft shadows, the menus,
the editor and btop colours) and re-colours it. Windows have no borders; the
shadow sets them off the wallpaper.

![Paros](preview.png)

## Palette

| Role | Colour |
| --- | --- |
| Background | `#131110` warm black |
| Text | `#F2EEE6` marble |
| Accent, cursor | `#8D8D8D` Vantablack grey |
| Menu selection | `#C1BDB8` marble grey |
| Terminal selection | `#413C38` graphite |
| Comments | `#96918C` ash |
| Red, yellow, green | `#D68A83`, `#E3CFA5`, `#A6C1A0` |
| Cyan, blue, magenta | `#9BC1C2`, `#8BA2B7`, `#BD96AB` |

The pigments are mixed halfway toward Omarchy's Vantablack greys, so code stays
readable without any colour shouting. Every text colour is at least 4.5:1 on
the background.

## Backgrounds

| Background | Intro | Loop |
| --- | --- | --- |
| `0-sunset` | Blooms the print out of black ink. | The sun path on the sea twinkles dot by dot, swells roll in toward the cliff, clouds drift, gulls cross. |
| `1-temple` | Blooms the print from the light. | Glare shimmers on the water, the sea swells, clouds drift past the temple. |

Each background follows Omarchy 4.6's layout. The still is
`backgrounds/<name>.webp`, the intro is `backgrounds/intros/<name>.mp4` and the
40 s seamless loop is `backgrounds/loops/<name>.mp4`. The intro plays once and
then hands off to the loop. On battery, Omarchy shows the still instead of the
loop. A loop's first frame matches its still, so the handoff is invisible.

The halftone dots stay on the print's screen and only change size, so the
scene moves the way the print would if it could. The top of each sky is soft
focus, so a Glassy or Clear bar sits on it cleanly.

## Install

```bash
omarchy theme install https://github.com/cempack/omarchy-paros-theme
```

Omarchy skips the Lua files of a theme installed from git, so the rounded
corners, shadows and borderless windows (`hyprland.lua`) and the Neovim colours
(`neovim.lua`) only apply from a local copy:

```bash
git clone https://github.com/cempack/omarchy-paros-theme ~/.config/omarchy/themes/paros
omarchy theme set paros
```

## Unlock screen

`unlock.png` sets the boot unlock screen in Dos Moos's layout: the Omarchy
wordmark above the cape, its temple and the sun on the sea. Pick it from the
Unlock menu.

![Unlock screen](preview-unlock.png)

## Credits

Built from Dos Moos by HANCORE, MIT licensed. Colours mixed with Omarchy's
Vantablack. See [LICENSE](LICENSE).
