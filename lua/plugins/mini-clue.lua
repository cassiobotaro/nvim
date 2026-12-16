-- shows the keys available after a prefix (<leader>, g, [ and ])
vim.pack.add { 'https://github.com/nvim-mini/mini.clue' }

local clue = require 'mini.clue'

clue.setup {
  triggers = {
    { mode = { 'n', 'x' }, keys = '<Leader>' },
    { mode = { 'n', 'x' }, keys = 'g' },
    { mode = { 'n', 'x' }, keys = '[' },
    { mode = { 'n', 'x' }, keys = ']' },
  },
  clues = {
    clue.gen_clues.g(),
    clue.gen_clues.square_brackets(),
    -- names for the groups; each map brings its own description
    { mode = { 'n', 'x' }, keys = '<Leader>g', desc = '+git' },
    { mode = 'n', keys = '<Leader>s', desc = '+search' },
  },
  window = {
    delay = 300, -- ms; arbitrary, short enough to help and long enough not to flash while typing a known map
    config = { width = 'auto' }, -- the default fixed width (30) cuts the longer descriptions
  },
}
