-- floating terminal toggled with <C-\>; hiding the window keeps the shell running

local api = vim.api

local state = { buf = -1, win = -1 }

local function float_config()
  -- arbitrary proportions: big enough to work in, with the code still visible around
  local width = math.floor(vim.o.columns * 0.9)
  local height = math.floor(vim.o.lines * 0.8)
  return {
    relative = 'editor',
    width = width,
    height = height,
    -- -1 row accounts for the border, drawn outside of width/height
    row = math.floor((vim.o.lines - height) / 2) - 1,
    col = math.floor((vim.o.columns - width) / 2),
    style = 'minimal',
  }
end

local function start_shell()
  -- :terminal may swap a new buffer into the window; the placeholder is then wiped
  local placeholder = api.nvim_create_buf(false, true)
  vim.bo[placeholder].bufhidden = 'wipe'
  state.win = api.nvim_open_win(placeholder, true, float_config())
  vim.cmd.terminal()

  state.buf = api.nvim_get_current_buf()
  vim.bo[state.buf].bufhidden = 'hide'
  vim.bo[state.buf].buflisted = false -- keep the shell out of the tabline and buffer pickers

  -- nvim only closes a shell that exits with status 0, and a bare `exit`
  -- returns the status of the last command, so a failed one leaves a dead buffer
  api.nvim_create_autocmd('TermClose', {
    buf = state.buf,
    callback = function(args)
      -- scheduled so nvim's own TermClose handlers still find the buffer
      vim.schedule(function()
        if api.nvim_buf_is_valid(args.buf) then
          api.nvim_buf_delete(args.buf, { force = true })
        end
      end)
    end,
  })
end

local function toggle()
  if api.nvim_win_is_valid(state.win) then
    api.nvim_win_hide(state.win)
    return
  end
  if api.nvim_buf_is_valid(state.buf) then
    state.win = api.nvim_open_win(state.buf, true, float_config())
  else
    start_shell()
  end
  vim.cmd.startinsert()
end

-- in terminal mode this shadows the built-in <C-\><C-n>
vim.keymap.set({ 'n', 'i', 't' }, [[<C-\>]], toggle, { desc = 'Toggle floating terminal' })

api.nvim_create_autocmd('VimResized', {
  group = api.nvim_create_augroup('terminal-resize', { clear = true }),
  callback = function()
    if api.nvim_win_is_valid(state.win) then
      api.nvim_win_set_config(state.win, float_config())
    end
  end,
})
