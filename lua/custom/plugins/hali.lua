-- hali.nvim: read-only Telescope finder over the local `hali` file ontology.
-- Requires the `hali` CLI on $PATH and Neovim 0.12+. Run `:checkhealth hali` to verify.
return {
  {
    'natemarks/hali',
    version = '*',
    cmd = 'Hali',
    keys = {
      { '<leader>o', group = '[O]ntology' },
      { '<leader>of', '<cmd>Hali find<CR>', desc = '[O]ntology [F]ind' },
      { '<leader>oc', '<cmd>Hali concepts<CR>', desc = '[O]ntology [C]oncepts' },
      { '<leader>ot', '<cmd>Hali types<CR>', desc = '[O]ntology [T]ypes' },
      { '<leader>or', '<cmd>Hali related<CR>', desc = '[O]ntology [R]elated' },
      { '<leader>oi', '<cmd>Hali info<CR>', desc = '[O]ntology [I]nfo' },
    },
  },
}
