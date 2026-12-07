local animate_scroll = function(before, after, mode)
  local execute = function(action)
    if type(action) == 'function' then
      action()
    elseif type(action) == 'string' then
      vim.api.nvim_feedkeys(vim.keycode(action), mode or 'n', false)
    end
  end
  local animate = require 'mini.animate'
  execute(before)
  animate.execute_after('scroll', function() execute(after) end)
end

---@module 'lazy'
---@type LazySpec
return {
  -- {
  --   'folke/which-key.nvim',
  --   event = 'VeryLazy',
  --   opts = {
  --     preset = 'helix',
  --     delay = '500',
  --     spec = {
  --       mode = { 'n', 'x' },
  --       { '<leader>b', group = 'buffer' },
  --       { '<leader>c', group = 'code' },
  --       { '<leader>f', group = 'find' },
  --       { '<leader>g', group = 'git' },
  --       { '<leader>l', group = 'lsp' },
  --       { '<leader>q', group = 'quickfix' },
  --       { '<leader>s', group = 'search' },
  --       { '<leader>w', group = 'window' },
  --       { '<leader>z', group = 'quit' },
  --     },
  --   },
  --   keys = {
  --     { '<leader>?', function() require('which-key').show { global = false } end, desc = 'Buffer Keymaps' },
  --   },
  -- },
  {
    'MagicDuck/grug-far.nvim',
    keys = {
      { '<leader>sr', ':GrugFar<cr>', desc = 'Search and replace' },
    },
  },
  {
    'kylechui/nvim-surround',
    event = 'VeryLazy',
  },
  {
    'wansmer/treesj',
    dependencies = { 'nvim-treesitter/nvim-treesitter' },
    keys = {
      { '<leader>ts', '<cmd>TSJToggle<cr>', desc = 'Toggle block split' },
    },
    opts = {
      use_default_keymaps = false,
    },
  },
  {
    'rachartier/tiny-cmdline.nvim',
    init = function() vim.o.cmdheight = 0 end,
    opts = function()
      local cmdline = require 'tiny-cmdline'
      return {
        position = {
          y = '15%',
        },
        menu_col_offset = 1,
        native_types = {},
        title = {
          enabled = true,
        },
        on_reposition = cmdline.adapters.blink,
      }
    end,
  },
  {
    'yorickpeterse/nvim-jump',
    event = 'VeryLazy',
    opts = {},
    config = function(_, opts)
      require('jump').setup(opts)
      vim.keymap.set({ 'n', 'x', 'o' }, 's', function() animate_scroll(require('jump').start, 'zz') end, { desc = 'Jump to keyword' })
    end,
  },
}
-- vim: ts=2 sts=2 sw=2 et
