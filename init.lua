--[[

=====================================================================
==================== READ THIS BEFORE CONTINUING ====================
=====================================================================
========                                    .-----.          ========
========         .----------------------.   | === |          ========
========         |.-""""""""""""""""""-.|   |-----|          ========
========         ||                    ||   | === |          ========
========         ||   KICKSTART.NVIM   ||   |-----|          ========
========         ||                    ||   | === |          ========
========         ||                    ||   |-----|          ========
========         ||:Tutor              ||   |:::::|          ========
========         |'-..................-'|   |____o|          ========
========         `"")----------------(""`   ___________      ========
========        /::::::::::|  |::::::::::\  \ no mouse \     ========
========       /:::========|  |==hjkl==:::\  \ required \    ========
========      '""""""""""""'  '""""""""""""'  '""""""""""'   ========
========                                                     ========
=====================================================================
=====================================================================

What is Kickstart?

  Kickstart.nvim is *not* a distribution.

  Kickstart.nvim is a starting point for your own configuration.
    The goal is that you can read every line of code, top-to-bottom, understand
    what your configuration is doing, and modify it to suit your needs.

    Once you've done that, you can start exploring, configuring and tinkering to
    make Neovim your own! That might mean leaving Kickstart just the way it is for a while
    or immediately breaking it into modular pieces. It's up to you!

    If you don't know anything about Lua, I recommend taking some time to read through
    a guide. One possible example which will only take 10-15 minutes:
      - https://learnxinyminutes.com/docs/lua/

    After understanding a bit more about Lua, you can use `:help lua-guide` as a
    reference for how Neovim integrates Lua.
    - :help lua-guide
    - (or HTML version): https://neovim.io/doc/user/lua-guide.html

Kickstart Guide:

  TODO: The very first thing you should do is to run the command `:Tutor` in Neovim.

    If you don't know what this means, type the following:
      - <escape key>
      - :
      - Tutor
      - <enter key>

    (If you already know the Neovim basics, you can skip this step.)

  Once you've completed that, you can continue working through **AND READING** the rest
  of the kickstart init.lua.

  Next, run AND READ `:help`.
    This will open up a help window with some basic information
    about reading, navigating and searching the builtin help documentation.

    This should be the first place you go to look when you're stuck or confused
    with something. It's one of my favorite Neovim features.

    MOST IMPORTANTLY, we provide a keymap "<space>sh" to [s]earch the [h]elp documentation,
    which is very useful when you're not exactly sure of what you're looking for.

  I have left several `:help X` comments throughout the init.lua
    These are hints about where to find more information about the relevant settings,
    plugins or Neovim features used in Kickstart.

   NOTE: Look for lines like this

    Throughout the file. These are for you, the reader, to help you understand what is happening.
    Feel free to delete them once you know what you're doing, but they should serve as a guide
    for when you are first encountering a few different constructs in your Neovim config.

If you experience any errors while trying to install kickstart, run `:checkhealth` for more info.

I hope you enjoy your Neovim journey,
- TJ

P.S. You can delete this when you're done too. It's your config now! :)
--]]

-- Disable verbose debug logging to prevent huge log files
vim.env.NVIM_LOG_LEVEL = 'WARN'

-- Set <space> as the leader key
-- See `:help mapleader`
--  NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
vim.g.mapleader = ','
vim.g.maplocalleader = ','

-- Set to true if you have a Nerd Font installed and selected in the terminal
vim.g.have_nerd_font = true

-- [[ Setting options ]]
-- See `:help vim.opt`
-- NOTE: You can change these options as you wish!
--  For more options, you can see `:help option-list`

-- Make line numbers default
vim.opt.number = true
-- You can also add relative line numbers, to help with jumping.
--  Experiment for yourself to see if you like it!
vim.opt.relativenumber = true

-- Enable mouse mode, can be useful for resizing splits for example!
-- 'a' is enabled
-- vim.opt.mouse = 'a'
vim.opt.mouse = ''

-- Don't show the mode, since it's already in the status line
-- vim.opt.showmode = false
vim.opt.showmode = true

-- Enable 24-bit RGB color in supported terminals
vim.opt.termguicolors = true

-- Sync clipboard between OS and Neovim.
--  Schedule the setting after `UiEnter` because it can increase startup-time.
--  Remove this option if you want your OS clipboard to remain independent.
--  See `:help 'clipboard'`
vim.schedule(function()
  vim.opt.clipboard = 'unnamedplus'
end)

-- Enable break indent
vim.opt.breakindent = true

-- Avoid writing editing artifacts/history to disk
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.writebackup = false
vim.opt.undofile = false
vim.opt.shadafile = 'NONE'

-- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Enable automatic buffer reload when files change on disk
-- This is essential when external tools modify your project files
--  See `:help 'autoread'`
vim.opt.autoread = true

-- Always enable English spellchecking
local spell_dir = vim.fn.stdpath 'config' .. '/spell'
if vim.fn.isdirectory(spell_dir) == 0 then
  vim.fn.mkdir(spell_dir, 'p')
end
local spellfile_path = spell_dir .. '/en.utf-8.add'
if vim.fn.filereadable(spellfile_path) == 0 then
  vim.fn.writefile({}, spellfile_path)
end

vim.opt.spell = true
vim.opt.spelllang = { 'en_us' }
vim.opt.spellfile = spellfile_path

-- Keep signcolumn on by default
vim.opt.signcolumn = 'yes'

-- Decrease update time
vim.opt.updatetime = 250

-- Decrease mapped sequence wait time
-- Displays which-key popup sooner
vim.opt.timeoutlen = 300

-- Configure how new splits should be opened
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Sets how neovim will display certain whitespace characters in the editor.
--  See `:help 'list'`
--  and `:help 'listchars'`
vim.opt.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

-- Preview substitutions live, as you type!
vim.opt.inccommand = 'split'

-- Show which line your cursor is on
vim.opt.cursorline = true

-- Minimal number of screen lines to keep above and below the cursor.
vim.opt.scrolloff = 10

-- [[ Basic Keymaps ]]
--  See `:help vim.keymap.set()`

-- Clear highlights on search when pressing <Esc> in normal mode
--  See `:help hlsearch`
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- NM: need to explore diagnistics from LSPs, etc.  seems cool
-- Diagnostic keymaps
vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })

local function open_readonly_doc_in_tab(path, close_desc)
  local origin_tab = vim.api.nvim_get_current_tabpage()
  vim.cmd('tabnew ' .. vim.fn.fnameescape(path))
  vim.bo.readonly = true
  vim.bo.modifiable = false

  vim.keymap.set('n', 'q', function()
    vim.cmd 'tabclose'
    if vim.api.nvim_tabpage_is_valid(origin_tab) then
      vim.api.nvim_set_current_tabpage(origin_tab)
    end
  end, { buffer = true, silent = true, desc = close_desc })
end

vim.keymap.set('n', '<leader>?', function()
  local cheatsheet_path = vim.fn.stdpath 'config' .. '/WHICHKEY-CHEATSHEET.md'
  open_readonly_doc_in_tab(cheatsheet_path, 'Close WhichKey cheatsheet tab')
end, { desc = 'Open WhichKey cheatsheet in new tab (read-only)' })

vim.keymap.set('n', '<leader>g?', function()
  local fugitive_doc_path = vim.fn.stdpath 'config' .. '/FUGITIVE.md'
  open_readonly_doc_in_tab(fugitive_doc_path, 'Close Fugitive docs tab')
end, { desc = 'Open Fugitive workflow doc in new tab (read-only)' })

-- NM: do I ever need built terminal
-- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
-- for people to discover. Otherwise, you normally need to press <C-\><C-n>, which
-- is not what someone will guess without a bit more experience.
--
-- NOTE: This won't work in all terminal emulators/tmux/etc. Try your own mapping
-- or just use <C-\><C-n> to exit terminal mode
-- vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- NM: dogmatic bullshit.  arrows are a fine way to move in insert mode
-- TIP: Disable arrow keys in normal mode
-- vim.keymap.set('n', '<left>', '<cmd>echo "Use h to move!!"<CR>')
-- vim.keymap.set('n', '<right>', '<cmd>echo "Use l to move!!"<CR>')
-- vim.keymap.set('n', '<up>', '<cmd>echo "Use k to move!!"<CR>')
-- vim.keymap.set('n', '<down>', '<cmd>echo "Use j to move!!"<CR>')

-- Keybinds to make split navigation easier.
--  Use CTRL+<hjkl> to switch between windows
--
--  See `:help wincmd` for a list of all window commands
vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

local function copy_to_clipboard(value, success_message)
  vim.fn.setreg('+', value)
  vim.notify(success_message, vim.log.levels.INFO)
end

vim.keymap.set('n', '<leader>yp', function()
  local file_path = vim.api.nvim_buf_get_name(0)
  if file_path == '' then
    vim.notify('No file in current buffer', vim.log.levels.WARN)
    return
  end

  local project_root = vim.fs.root(0, { '.git' }) or vim.fn.getcwd()
  local absolute_file = vim.fs.normalize(vim.fn.fnamemodify(file_path, ':p'))
  local absolute_root = vim.fs.normalize(vim.fn.fnamemodify(project_root, ':p'))
  local root_prefix = absolute_root .. '/'

  local value = absolute_file
  if absolute_file == absolute_root then
    value = vim.fn.fnamemodify(absolute_file, ':t')
  elseif vim.startswith(absolute_file, root_prefix) then
    value = absolute_file:sub(#root_prefix + 1)
  end

  copy_to_clipboard(value, 'Copied project-relative path: ' .. value)
end, { desc = '[Y]ank file [P]ath (project-relative)' })

vim.keymap.set('n', '<leader>yf', function()
  local file_path = vim.api.nvim_buf_get_name(0)
  if file_path == '' then
    vim.notify('No file in current buffer', vim.log.levels.WARN)
    return
  end

  local filename = vim.fn.fnamemodify(file_path, ':t')
  copy_to_clipboard(filename, 'Copied filename: ' .. filename)
end, { desc = '[Y]ank [F]ilename' })

vim.keymap.set('n', '<leader>ys', function()
  local current_dir = vim.fs.normalize(vim.fn.fnamemodify(vim.fn.getcwd(), ':p'))
  local scratch_file = current_dir .. '/scratch.txt'

  if vim.fn.filereadable(scratch_file) == 0 then
    vim.notify('Scratch file does not exist: ' .. scratch_file, vim.log.levels.WARN)
    vim.notify('Create it only after adding ignore rules', vim.log.levels.INFO)
    return
  end

  vim.cmd 'tabnew'
  vim.cmd('edit ' .. vim.fn.fnameescape(scratch_file))
end, { desc = 'Open cwd [S]cratch (if exists)' })

-- [[ Basic Autocommands ]]
--  See `:help lua-guide-autocommands`

-- Highlight when yanking (copying) text
--  Try it with `yap` in normal mode
--  See `:help vim.hl.on_yank()`
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})

vim.api.nvim_create_autocmd({ 'BufWinEnter', 'WinEnter' }, {
  desc = 'Keep English spellchecking enabled in file buffers',
  group = vim.api.nvim_create_augroup('kickstart-force-english-spell', { clear = true }),
  callback = function(args)
    -- special buffers (neo-tree, telescope, help, quickfix, terminal) set buftype;
    -- spell-checking their file names and UI text only adds red underlines
    if vim.bo[args.buf].buftype ~= '' then
      vim.opt_local.spell = false
      return
    end
    vim.opt_local.spell = true
    vim.opt_local.spelllang = { 'en_us' }
  end,
})

-- Neovim has no built-in detection for Go templates; gopls and treesitter both expect `gotmpl`.
vim.filetype.add {
  extension = { gotmpl = 'gotmpl' },
}

-- Check for external file changes and reload buffers
-- Triggers when you return to Neovim, switch buffers, or close a terminal
--  See `:help autoread` and `:help checktime`
vim.api.nvim_create_autocmd({ 'FocusGained', 'BufEnter', 'TermClose' }, {
  desc = 'Reload files changed outside Neovim',
  group = vim.api.nvim_create_augroup('auto-reload-files', { clear = true }),
  callback = function()
    vim.cmd 'checktime'
  end,
})

-- [[ Install `lazy.nvim` plugin manager ]]
--    See `:help lazy.nvim.txt` or https://github.com/folke/lazy.nvim for more info
local lazypath = vim.fn.stdpath 'data' .. '/lazy/lazy.nvim'
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = 'https://github.com/folke/lazy.nvim.git'
  local out = vim.fn.system { 'git', 'clone', '--filter=blob:none', '--branch=stable', lazyrepo, lazypath }
  if vim.v.shell_error ~= 0 then
    error('Error cloning lazy.nvim:\n' .. out)
  end

  -- `stable` moves, and lazy.nvim cannot restore itself, so a fresh install would drift from
  -- lazy-lock.json (and dirty it). Check out the pinned commit; keep `stable` if there is none.
  local lockfile = vim.fn.stdpath 'config' .. '/lazy-lock.json'
  local read_ok, lock = pcall(function()
    return vim.json.decode(table.concat(vim.fn.readfile(lockfile), '\n'))
  end)
  local pinned = read_ok and lock['lazy.nvim'] and lock['lazy.nvim'].commit
  if pinned then
    vim.fn.system { 'git', '-C', lazypath, 'checkout', '--quiet', pinned }
  end
end ---@diagnostic disable-next-line: undefined-field
vim.opt.rtp:prepend(lazypath)

-- Keep Neovim's data site dir on runtimepath so Treesitter parsers/queries
-- installed under stdpath('data')/site are discoverable even if Treesitter
-- initializes later via lazy loading.
local function ensure_data_site_in_rtp()
  local data_site_path = vim.fn.stdpath 'data' .. '/site/'
  local data_site_path_no_slash = data_site_path:gsub('/+$', '')
  local rtp_paths = vim.opt.rtp:get()
  if not vim.tbl_contains(rtp_paths, data_site_path) and not vim.tbl_contains(rtp_paths, data_site_path_no_slash) then
    vim.opt.rtp:append(data_site_path)
  end
end

ensure_data_site_in_rtp()

-- [[ Configure and install plugins ]]
--
--  To check the current status of your plugins, run
--    :Lazy
--
--  You can press `?` in this menu for help. Use `:q` to close the window
--
--  To update plugins you can run
--    :Lazy update
--
-- NOTE: Here is where you install your plugins.
require('lazy').setup({
  -- NOTE: Plugins can be added with a link (or for a github repo: 'owner/repo' link).
  {
    'tpope/vim-sleuth', -- Detect tabstop and shiftwidth automatically
    config = function()
      require('custom.plugins.sleuth.config').setup()
      require('custom.plugins.sleuth.keymaps').setup()
    end,
  },

  {
    'kdheepak/lazygit.nvim',
    cmd = require('custom.plugins.lazygit.config').commands,
    -- optional for floating window border decoration
    dependencies = require('custom.plugins.lazygit.config').dependencies,
    -- setting the keybinding for LazyGit with 'keys' is recommended in
    -- order to load the plugin when the command is run for the first time
    keys = require('custom.plugins.lazygit.keymaps').get,
    config = function()
      require('custom.plugins.lazygit.config').setup()
    end,
  },
  -- NOTE: Plugins can also be added by using a table,
  -- with the first argument being the link and the following
  -- keys can be used to configure plugin behavior/loading/etc.
  --
  -- Use `opts = {}` to force a plugin to be loaded.
  --

  -- Here is a more advanced example where we pass configuration
  -- options to `gitsigns.nvim`. This is equivalent to the following Lua:
  --    require('gitsigns').setup({ ... })
  --
  -- See `:help gitsigns` to understand what the configuration keys do
  { -- Adds git related signs to the gutter, as well as utilities for managing changes
    'lewis6991/gitsigns.nvim',
    opts = {
      signs = {
        add = { text = '+' },
        change = { text = '~' },
        delete = { text = '_' },
        topdelete = { text = '‾' },
        changedelete = { text = '~' },
      },
    },
  },

  -- NOTE: Plugins can also be configured to run Lua code when they are loaded.
  --
  -- This is often very useful to both group configuration, as well as handle
  -- lazy loading plugins that don't need to be loaded immediately at startup.
  --
  -- For example, in the following configuration, we use:
  --  event = 'VimEnter'
  --
  -- which loads which-key before all the UI elements are loaded. Events can be
  -- normal autocommands events (`:help autocmd-events`).
  --
  -- Then, because we use the `config` key, the configuration only runs
  -- after the plugin has been loaded:
  --  config = function() ... end

  { -- Useful plugin to show you pending keybinds.
    'folke/which-key.nvim',
    event = 'VimEnter', -- Sets the loading event to 'VimEnter'
    opts = require 'custom.plugins.which_key.config',
  },

  -- NOTE: Plugins can specify dependencies.
  --
  -- The dependencies are proper plugin specifications as well - anything
  -- you do for a plugin at the top level, you can do for a dependency.
  --
  -- Use the `dependencies` key to specify the dependencies of a particular plugin

  require 'custom.plugins.telescope',

  -- LSP Plugins
  {
    -- `lazydev` configures Lua LSP for your Neovim config, runtime and plugins
    -- used for completion, annotations and signatures of Neovim apis
    'folke/lazydev.nvim',
    ft = 'lua',
    opts = {
      library = {
        -- Load luvit types when the `vim.uv` word is found
        { path = 'luvit-meta/library', words = { 'vim%.uv' } },
      },
    },
  },
  { 'Bilal2453/luvit-meta', lazy = true },
  {
    -- Main LSP Configuration
    'neovim/nvim-lspconfig',
    dependencies = {
      -- Automatically install LSPs and related tools to stdpath for Neovim
      { 'mason-org/mason.nvim', config = true }, -- NOTE: Must be loaded before dependants
      'mason-org/mason-lspconfig.nvim',
      'WhoIsSethDaniel/mason-tool-installer.nvim',

      -- Useful status updates for LSP.
      -- NOTE: `opts = {}` is the same as calling `require('fidget').setup({})`
      { 'j-hui/fidget.nvim', opts = {} },

      -- Allows extra capabilities provided by nvim-cmp
      'hrsh7th/cmp-nvim-lsp',
    },
    config = function()
      require('custom.lsp').setup()
    end,
  },

  -- { -- Autoformat
  --   'stevearc/conform.nvim',
  --   event = { 'BufWritePre' },
  --   cmd = { 'ConformInfo' },
  --   keys = {
  --     {
  --       '<leader>f',
  --       function()
  --         require('conform').format { async = true, lsp_format = 'fallback' }
  --       end,
  --       mode = '',
  --       desc = '[F]ormat buffer',
  --     },
  --   },
  --   opts = {
  --     notify_on_error = false,
  --     format_on_save = function(bufnr)
  --       -- Disable "format_on_save lsp_fallback" for languages that don't
  --       -- have a well standardized coding style. You can add additional
  --       -- languages here or re-enable it for the disabled ones.
  --       local disable_filetypes = { c = true, cpp = true }
  --       local lsp_format_opt
  --       if disable_filetypes[vim.bo[bufnr].filetype] then
  --         lsp_format_opt = 'never'
  --       else
  --         lsp_format_opt = 'fallback'
  --       end
  --       return {
  --         timeout_ms = 500,
  --         lsp_format = lsp_format_opt,
  --       }
  --     end,
  --     formatters_by_ft = {
  --       lua = { 'stylua' },
  --       -- Conform can also run multiple formatters sequentially
  --       -- python = { "isort", "black" },
  --       --
  --       -- You can use 'stop_after_first' to run the first available formatter from the list
  --       -- javascript = { "prettierd", "prettier", stop_after_first = true },
  --     },
  --   },
  -- },

  require 'custom.plugins.completion',

  { -- You can easily change to a different colorscheme.
    -- Change the name of the colorscheme plugin below, and then
    -- change the command in the config to whatever the name of that colorscheme is.
    --
    -- If you want to see what colorschemes are already installed, you can use `:Telescope colorscheme`.
    'folke/tokyonight.nvim',
    priority = 1000, -- Make sure to load this before all the other start plugins.
    init = function()
      -- Load the colorscheme here.
      -- Like many other themes, this one has different styles, and you could load
      -- any other, such as 'tokyonight-storm', 'tokyonight-moon', or 'tokyonight-day'.
      vim.cmd.colorscheme 'tokyonight-night'

      -- You can configure highlights by doing something like:
      vim.cmd.hi 'Comment gui=none'
    end,
  },

  -- Highlight todo, notes, etc in comments
  { 'folke/todo-comments.nvim', event = 'VimEnter', dependencies = { 'nvim-lua/plenary.nvim' }, opts = { signs = false } },
  require 'custom.plugins.harpoon',
  require 'custom.plugins.mini',
  require 'custom.plugins.treesitter',
  require 'custom.plugins.neotest',
  {
    'sindrets/diffview.nvim',
    -- cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewToggleFiles", "DiffviewFocusFiles" },
    config = function()
      require('diffview').setup()
    end,
  },
  require 'custom.plugins.copilot',
  -- These plugin specs intentionally remain in `lua/kickstart/plugins/*.lua`
  -- while most other modules live under `lua/custom`.
  --
  -- NOTE: Keep this list as the explicit "vendor" plugin set.
  --  Uncomment `lint` below if you want to enable it.
  --
  require 'kickstart.plugins.debug',
  require 'kickstart.plugins.indent_line',
  -- require 'kickstart.plugins.lint',
  require 'kickstart.plugins.autopairs',
  require 'kickstart.plugins.neo-tree',
  require 'kickstart.plugins.gitsigns', -- adds gitsigns recommend keymaps

  -- NOTE: The import below auto-loads plugin specs from `lua/custom/plugins/*.lua`.
  -- This is your primary customization surface.
  { import = 'custom.plugins' },
  --
  -- For additional information with loading, sourcing and examples see `:help lazy.nvim-🔌-plugin-spec`
  -- Or use telescope!
  -- In normal mode type `<space>sh` then write `lazy.nvim-plugin`
  -- you can continue same window with `<space>sr` which resumes last telescope search
}, {
  rocks = {
    enabled = false,
  },
  ui = {
    -- If you are using a Nerd Font: set icons to an empty table which will use the
    -- default lazy.nvim defined Nerd Font icons, otherwise define a unicode icons table
    icons = vim.g.have_nerd_font and {} or {
      cmd = '⌘',
      config = '🛠',
      event = '📅',
      ft = '📂',
      init = '⚙',
      keys = '🗝',
      plugin = '🔌',
      runtime = '💻',
      require = '🌙',
      source = '📄',
      start = '🚀',
      task = '📌',
      lazy = '💤 ',
    },
  },
})

-- lazy.nvim can reset runtimepath during setup; ensure this remains present.
ensure_data_site_in_rtp()

-- JSON formatting keymap (requires external `jq`).
-- Keeps buffer unchanged when `jq` is missing or JSON is invalid.
vim.keymap.set('n', '<leader>cj', function()
  if vim.fn.executable 'jq' == 0 then
    vim.notify("`jq` executable not found. Install jq to use <leader>cj.", vim.log.levels.ERROR)
    return
  end

  local input = table.concat(vim.api.nvim_buf_get_lines(0, 0, -1, false), '\n')
  local result = vim.system({ 'jq', '.' }, { stdin = input, text = true }):wait()

  if result.code ~= 0 then
    local error_message = (result.stderr or 'Failed to format JSON with jq'):gsub('%s+$', '')
    vim.notify(error_message, vim.log.levels.ERROR)
    return
  end

  local output = result.stdout or ''
  if output:sub(-1) == '\n' then
    output = output:sub(1, -2)
  end

  local view = vim.fn.winsaveview()
  vim.api.nvim_buf_set_lines(0, 0, -1, false, vim.split(output, '\n', { plain = true }))
  vim.fn.winrestview(view)
end, { desc = '[C]ode format [J]SON buffer' })

-- Quicksave command
vim.keymap.set('n', '<leader>ss', ':update<CR>', { noremap = true, desc = 'Write current buffer' })
vim.keymap.set('v', '<leader>ss', '<C-C>:update<CR>', { noremap = true, desc = 'Write current buffer' })
vim.keymap.set('n', '<leader>sa', ':wall<CR>', { noremap = true, desc = 'Write all buffers' })

-- Reload all buffers from disk
vim.keymap.set('n', '<leader>sr', function()
  local buffers_reloaded = 0
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.api.nvim_buf_is_loaded(buf) and vim.bo[buf].buftype == '' then
      local buf_name = vim.api.nvim_buf_get_name(buf)
      if buf_name ~= '' and vim.fn.filereadable(buf_name) == 1 then
        vim.api.nvim_buf_call(buf, function()
          vim.cmd 'checktime'
        end)
        buffers_reloaded = buffers_reloaded + 1
      end
    end
  end
  vim.notify(string.format('Checked %d buffer(s) for changes', buffers_reloaded), vim.log.levels.INFO)
end, { desc = '[S]ave: [R]eload all buffers from disk' })

vim.keymap.set('n', '<leader>ts', function()
  vim.opt_local.spell = not vim.opt_local.spell:get()
end, { desc = '[T]oggle [S]pellcheck' })

-- Quick quit command
vim.keymap.set('n', '<leader>e', ':quit<CR>', { noremap = true, desc = 'Quit current window' })
vim.keymap.set('n', '<leader>E', ':qa!<CR>', { noremap = true, desc = 'Quit all windows' })
-- The line beneath this is called `modeline`. See `:help modeline`
-- vim: ts=2 sts=2 sw=2 et
