-- `pydrill` (~/drills/pydrill) launches nvim with PYDRILL=1: load the drill
-- plugin, and keep Copilot out entirely so practice is unassisted.
local drilling = vim.env.PYDRILL ~= nil

---@type LazySpec
return {
  { "github/copilot.vim", enabled = not drilling },
  {
    dir = vim.fn.expand "~/drills/pydrill",
    name = "pydrill",
    cond = drilling,
    lazy = false,
    config = function() require("pydrill").setup() end,
  },
}
