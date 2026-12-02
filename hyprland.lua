-- Aquarelle: a wash of slate and ochre that slowly flows around the focused
-- window, a soft shadow like paint pooling on paper, and windows that settle
-- like a brush lifting off. Appearance > Animations still turns all of it off.

local wash = { "rgba(48668bff)", "rgba(8aa6c8ff)", "rgba(c9a15aff)", "rgba(8a6416ff)", "rgba(48668bff)" }
local active_border_color = { colors = wash, angle = 45 }
local inactive_border_color = { colors = { "rgba(d4ccbccc)", "rgba(c8bfaecc)" }, angle = 45 }

hl.config({
  general = {
    col = {
      active_border = active_border_color,
      inactive_border = inactive_border_color,
    },
  },

  group = {
    col = {
      border_active = active_border_color,
      border_inactive = inactive_border_color,
    },
  },

  decoration = {
    -- A soft wash of colour bleeding out from the focused window, turning with its border.
    shadow = {
      enabled = true,
      range = 22,
      render_power = 3,
      color = {
        colors = { "rgba(48668b30)", "rgba(8aa6c82c)", "rgba(c9a15a30)", "rgba(8a641628)", "rgba(48668b30)" },
        angle = 45,
      },
      color_inactive = "rgba(2d344018)",
    },

    -- The darker line a wash leaves where it dries.
    glow = {
      enabled = true,
      range = 3,
      render_power = 4,
      color = {
        colors = { "rgba(48668b1c)", "rgba(8a64161a)", "rgba(48668b1c)" },
        angle = 45,
      },
      color_inactive = "rgba(00000000)",
    },
  },
})

-- A brush lifting off the paper: an easy start and a long, soft finish.
hl.curve("aqBrush", { type = "bezier", points = { { 0.2, 0.9 }, { 0.25, 1 } } })
hl.curve("aqSettle", { type = "bezier", points = { { 0.3, 1 }, { 0.45, 1 } } })
hl.curve("aqFade", { type = "bezier", points = { { 0.45, 0 }, { 0.7, 0.45 } } })
hl.curve("aqTurn", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })

hl.animation({ leaf = "windowsIn", enabled = true, speed = 4.2, bezier = "aqBrush", style = "popin 96%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 2.2, bezier = "aqFade", style = "popin 96%" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 3.6, bezier = "aqSettle" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 3.4, bezier = "aqSettle" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 3, bezier = "aqBrush", style = "popin 97%" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 4, bezier = "aqSettle", style = "slidefade 10%" })

-- The wash flows once around every ten seconds.
hl.animation({ leaf = "border", enabled = true, speed = 3, bezier = "aqSettle" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 100, bezier = "aqTurn", style = "loop" })
hl.animation({ leaf = "shadowangle", enabled = true, speed = 100, bezier = "aqTurn", style = "loop" })
hl.animation({ leaf = "glowangle", enabled = true, speed = 100, bezier = "aqTurn", style = "loop" })
