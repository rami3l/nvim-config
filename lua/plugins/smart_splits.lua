---@type LazySpec
return {
  "smart-splits-nvim/smart-splits.nvim",
  specs = {
    {
      "AstroNvim/astrocore",
      opts = function(_, opts)
        local n = opts.mappings.n

        local smart_splits = require("smart-splits")

        n["<A-k>"] = { smart_splits.resize_up, desc = "Resize split up" }
        n["<A-j>"] = { smart_splits.resize_down, desc = "Resize split down" }
        n["<A-h>"] = { smart_splits.resize_left, desc = "Resize split left" }
        n["<A-l>"] = { smart_splits.resize_right, desc = "Resize split right" }

        -- By default, <C-w>(HJKL) will move the split to the far left, bottom, top or right respectively.
        -- The following snippet also enables the split to swap places with a neighbor.

        ---@param direction "up"|"down"|"left"|"right"
        local function swap_split_entry(direction)
          return {
            function()
              smart_splits["swap_buf_" .. direction]()
              smart_splits["move_cursor_" .. direction]()
            end,
            desc = "Swap split " .. direction,
          }
        end

        local swap_up = swap_split_entry("up")
        local swap_down = swap_split_entry("down")
        local swap_left = swap_split_entry("left")
        local swap_right = swap_split_entry("right")

        local prefix = "<C-w><C-s>"
        n[prefix] = { desc = "Swap split" }
        n["<CA-k>"], n[prefix .. "k"], n[prefix .. "<C-k>"] = swap_up, swap_up, swap_up
        n["<CA-j>"], n[prefix .. "j"], n[prefix .. "<C-j>"] = swap_down, swap_down, swap_down
        n["<CA-h>"], n[prefix .. "h"], n[prefix .. "<C-h>"] = swap_left, swap_left, swap_left
        n["<CA-l>"], n[prefix .. "l"], n[prefix .. "<C-l>"] = swap_right, swap_right, swap_right
      end,
    },
  },
}
