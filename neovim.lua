return {
  {
    "bjarneo/aether.nvim",
    branch = "v3",
    name = "aether",
    priority = 1000,
    opts = {
      transparent = false,
      colors = {
        bg         = "#131110",
        dark_bg    = "#131110",
        darker_bg  = "#0C0B0A",
        lighter_bg = "#2E2C2A",

        fg         = "#F2EEE6",
        dark_fg    = "#C1BDB8",
        light_fg   = "#F9F6F1",
        bright_fg  = "#F9F6F1",
        muted      = "#96918C",   -- comments (Ash)

        -- black ink on marble, in Vantablack greys, all AA on bg:
        red        = "#D68A83",   -- errors (Red)
        orange     = "#D8B494",   -- numbers / constants (Orange)
        yellow     = "#E3CFA5",   -- keywords / types (Yellow)
        green      = "#A6C1A0",   -- strings (Green)
        cyan       = "#9BC1C2",   -- members / fields (Cyan)
        blue       = "#8BA2B7",   -- functions / methods (Blue)
        purple     = "#A79DBC",   -- control keywords (Violet)
        brown      = "#96918C",   -- deprecated / special (Ash)

        bright_red    = "#E79992",
        bright_yellow = "#F4DFB5",
        bright_green  = "#B6D1B0",
        bright_cyan   = "#ABD1D2",
        bright_blue   = "#9AB2C7",
        bright_purple = "#B7ADCC",

        accent               = "#8D8D8D",
        cursor               = "#8D8D8D",
        foreground           = "#F2EEE6",
        background           = "#131110",
        selection             = "#58514C",
        selection_foreground = "#F2EEE6",
        selection_background = "#131110",
      },
      on_highlights = function(hl, c)
        hl.CursorLine = { bg = "#242221" }
        hl.CursorLineNr = { fg = c.yellow, bold = true }
        hl.LspReferenceText = { bg = c.selection, fg = c.bright_fg }
        hl.LspReferenceRead = hl.LspReferenceText
        hl.LspReferenceWrite = hl.LspReferenceText
        -- Picker path/dir legible (was NonText #535864 ~2.6:1) -> Ash, AA on bg & hover
        hl.SnacksPickerDir         = { fg = c.muted }
        hl.SnacksPickerPathHidden  = { fg = c.muted }
        hl.SnacksPickerPathIgnored = { fg = c.muted }
        -- Picker hover row (was Visual #4B5264). #242221 chosen for the look (dir-on-hover ~3.87:1, just under AA 4.5, >3:1). Strict-AA option was #0C0B0A (4.80:1). Matches hl.CursorLine above.
        hl.SnacksPickerListCursorLine = { bg = "#242221" }
      end,
    },
    config = function(_, opts)
      require("aether").setup(opts)
      vim.cmd.colorscheme("aether")
    end,
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "aether",
    },
  },
}
