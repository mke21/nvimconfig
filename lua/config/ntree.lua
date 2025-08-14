-- optionally enable 24-bit colour
vim.opt.termguicolors = true

local gheight = vim.api.nvim_list_uis()[1].height
local gwidth = vim.api.nvim_list_uis()[1].width
local width = math.floor(gwidth * 0.8)  -- Wider than before
local height = math.floor(gheight * 0.8)

require('nvim-tree').setup {
  auto_reload_on_write = true,
  sync_root_with_cwd = true,
  sort = {
    sorter = "case_sensitive",
  },
  view = {
    float = {
      enable = true,
      open_win_config = {
        relative = "editor",
        width = width,
        height = height,
        row = math.floor((gheight - height) * 0.5),
        col = math.floor((gwidth - width) * 0.5),
        border = "rounded",
      }
    }
  },
  renderer = {
    group_empty = true,
  },
  filters = {
    dotfiles = true,
  },
}


