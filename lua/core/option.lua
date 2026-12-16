vim.opt.number = true -- show line numbers
vim.opt.tabstop = 2 -- number of spaces that a <Tab> in the file counts for
vim.opt.softtabstop = 2 -- number of spaces that a <Tab> counts for while performing editing operations, like inserting a <Tab> or using <BS>
vim.opt.shiftwidth = 2 -- number of spaces to use for each step of (auto)indent
vim.opt.expandtab = true -- in Insert mode: Use the appropriate number of spaces to insert a <Tab>
vim.opt.undofile = true -- automatically saves undo history
vim.opt.clipboard = 'unnamedplus' -- use system clipboard
vim.opt.signcolumn = 'yes' -- show sign columns (even blank)
vim.opt.showbreak = '↪' -- string to put at the start of lines that have been wrapped
vim.opt.ignorecase = true -- ignore case in search patterns
vim.opt.smartcase = true -- override ignorecase when search pattern has uppercase
vim.opt.shiftround = true -- round indent to multiple of 'shiftwidth'.  Applies to > and < commands
vim.opt.updatetime = 100 -- if this many milliseconds nothing is typed the swap file will be written to disk. Also used for the CursorHold autocommand event
vim.opt.scrolloff = 12 -- minimal number of screen lines to keep above and below the cursor
vim.opt.scrolloffpad = 1 -- apply 'scrolloff' at the end of the file too, instead of letting the cursor reach the bottom
vim.opt.breakindent = true -- enable break indent
vim.opt.cursorline = true -- highlight current line
vim.opt.splitright = true -- open vertical splits to the right
vim.opt.splitbelow = true -- open horizontal splits below
vim.opt.title = true -- set the title of window to the value of the titlestring
vim.opt.foldmethod = 'expr' -- set fold method to expression
vim.opt.foldexpr = 'v:lua.vim.treesitter.foldexpr()' -- use neovim built-in treesitter fold expression
vim.opt.foldlevel = 99 -- set fold level to 99 (so that all folds are open by default)
vim.opt.foldlevelstart = 99 -- start editing with all folds open
vim.opt.winborder = 'rounded' -- default border for all floating windows
vim.opt.confirm = true -- ask to save changes instead of failing commands like :q on modified buffers
vim.opt.inccommand = 'split' -- live preview of :s with a split listing every affected line

-- experimental redesign of the messages and cmdline UI (:h ui2);
-- shows messages in the cmdline area without "Press ENTER" prompts
-- private API (already renamed once, from vim._extui); don't let a rename break boot
local ok, ui2 = pcall(require, 'vim._core.ui2')
if ok then
  ui2.enable {}
else
  vim.notify('vim._core.ui2 not found; the messages UI fell back to the default', vim.log.levels.WARN)
end
