-- Moves between blocks with ]o and [o. LazyVim only maps functions, classes and
-- parameters; these keys go into the same move table so both sets work together.
return {
  {
    "nvim-treesitter/nvim-treesitter-textobjects",
    opts = function(_, opts)
      opts.move = opts.move or { enable = true, set_jumps = true, keys = {} }
      opts.move.keys = opts.move.keys or {}

      local add = function(group, lhs, query)
        opts.move.keys[group] = opts.move.keys[group] or {}
        opts.move.keys[group][lhs] = query
      end

      -- One key for every "block-ish" region, the same union LazyVim's `o`
      -- text object uses; the move module accepts a list and takes the nearest.
      local blocks = { "@block.outer", "@conditional.outer", "@loop.outer" }
      add("goto_next_start", "]o", blocks)
      add("goto_previous_start", "[o", blocks)
    end,
  },
}
