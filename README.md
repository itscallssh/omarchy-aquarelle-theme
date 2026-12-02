# Aquarelle

An Omarchy theme painted in watercolour.

Aquarelle is a quiet, light theme on warm cold-press paper: slate ink for the
text, a slate and ochre wash for the highlights, and four original watercolour
landscapes in 4K. Each landscape hides one small piece of magic, washes onto
the paper in its intro, and gently breathes in a seamless loop.

![Aquarelle on the desktop](preview.png)

![Lake](backgrounds/1-lake.jpg)

| Moor | Fjord | Estuary |
| --- | --- | --- |
| ![Moor](backgrounds/2-moor.jpg) | ![Fjord](backgrounds/3-fjord.jpg) | ![Estuary](backgrounds/4-estuary.jpg) |

## What you get

- **Palette**: a light theme on paper white (`#f1ece2`) with slate ink text
  (`#2d3440`), a slate-blue accent (`#48668b`) and earthy pigments for the
  terminal: burnt sienna, sap green, raw umber, ochre, indigo, heather and
  teal. Text reads at 10:1 on the paper, and every colour at 3:1 or better.
- **Wash border**: the focused window's border runs from slate to pale wash,
  ochre and raw umber and back, and flows slowly around the window, once every
  ten seconds. A soft wash of the same colours bleeds out behind it, with the
  faint darker line a wash leaves as it dries.
- **Brush motion**: windows settle like a brush lifting off the paper, close
  with a short fade, and workspaces slide with a soft fade.
- **Shell**: menus, the launcher and the lock screen are sheets of paper edged
  in the same wash.
- **Backgrounds**: four watercolour landscapes, all 3840x2160, each with a 4K
  intro and a seamless 12-second loop:
  1. **Lake**: a mountain lake at first light with mist in the valleys. A
     rowing boat floats over a reflection full of stars that twinkle in the
     loop.
  2. **Moor**: rain clouds over a moorland wall. Through its old gate a little
     summer light breathes in and out.
  3. **Fjord**: a winter fjord at dusk. Its lighthouse sends out paper birds
     instead of a beam.
  4. **Estuary**: wet sands and a boardwalk at evening. A lantern on the last
     post flickers, and its reflection is a crescent moon.

  Every intro starts on bare paper and washes the painting in from the sky
  down: wet, soft colour first, with the detail drying in. Every loop drifts
  the clouds, ripples the water and lets the small magic move.

## Install

Clone it straight into your themes, drop the `.git` folder, and apply it:

```bash
git clone --depth 1 https://github.com/itscallssh/omarchy-aquarelle-theme ~/.config/omarchy/themes/aquarelle
rm -rf ~/.config/omarchy/themes/aquarelle/.git
omarchy theme set aquarelle
```

The flowing border, wash, and window motion live in `hyprland.lua`. Omarchy
drops a theme's Lua when the theme is installed with
`omarchy theme install <git url>`, so install it as above. Installed from git,
Aquarelle still has its palette, borders, shell, backgrounds, intros and loops,
but the border stands still.

## Notes

- An intro plays at login, when you switch to Aquarelle, and when you pick one
  of its backgrounds. Appearance > Animations turns intros, loops and the
  flowing border off; `omarchy theme bg intro toggle` turns intros off on
  their own.
- Omarchy pauses the background loops on battery by itself.
- Needs Hyprland 0.57 or newer for the drying line (`decoration.glow`) and the
  turning wash.

## License

MIT. See [LICENSE](LICENSE).
