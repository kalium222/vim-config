-- Basic Keymap

-- leaderkey should be defined before lazy-plug
-- it is defined in the lua/options.lua

local default_opts = {
  noremap = true,
  silent = true,
}

---@class Mapping
---@field [1] string          lhs
---@field [2] string|function rhs
---@field mode? string|table        default 'n'
---@field opts? table         merged onto default_opts

---@type Mapping[]
local mappings = {
  -- nvimtree
  { '<Leader>\\', '<cmd>NvimTreeToggle<CR>' },
  { '<Leader>|',  '<cmd>NvimTreeFocus<CR>' },
  -- Lspsaga
  { 'gd',         '<cmd>Lspsaga goto_definition<CR>' },
  { 'grt',        '<cmd>Lspsaga goto_type_definition<CR>' },
  { 'grr',        '<cmd>Lspsaga finder<CR>' },
  { 'grn',        '<cmd>Lspsaga rename<CR>' },
  { 'K',          '<cmd>Lspsaga hover_doc<CR>' },
  { 'gra',        '<cmd>Lspsaga code_action<CR>',            mode = { 'n', 'x' } },
  { ']d',         '<cmd>Lspsaga diagnostic_jump_next<CR>' },
  { '[d',         '<cmd>Lspsaga diagnostic_jump_prev<CR>' },
  { '<C-w>d',     '<cmd>Lspsaga show_cursor_diagnostics<CR>' },
  -- Telescope
  { '<Leader>ff', '<cmd>Telescope find_files<CR>' },
  { '<Leader>fg', '<cmd>Telescope live_grep<CR>' },
  { '<Leader>fb', '<cmd>Telescope buffers<CR>' },
  { '<Leader>fh', '<cmd>Telescope help_tags<CR>' },
  -- ToggleTerm
  { '<Leader>ts', '<cmd>ToggleTerm direction=horizontal<CR>' },
  { '<Leader>tv', '<cmd>ToggleTerm direction=vertical<CR>' },
  { '<Leader>tf', '<cmd>ToggleTerm direction=float<CR>' },
  { '<Leader>tt', '<cmd>ToggleTerm direction=tab<CR>' },
  -- others
  -- { '<Leader>,',  '<cmd>pop<CR>' },
  -- { '<Leader>.',  '<cmd>tag<CR>' },
}

for _, m in ipairs(mappings) do
  vim.keymap.set(m.mode or 'n', m[1], m[2], vim.tbl_extend('force', default_opts, m.opts or {}))
end
