-- Utilitarian colorscheme
-- Based on the pure primary terminal palette from the Utilitarian design system
-- Hard edges, maximum contrast, pure black background

local M = {}

function M.setup()
  vim.cmd 'highlight clear'
  if vim.fn.exists 'syntax_on' then
    vim.cmd 'syntax reset'
  end

  vim.o.background = 'dark'
  vim.g.colors_name = 'utilitarian'

  local colors = {
    black = '#000000',
    white = '#ffffff',
    bright_white = '#ffffff',
    gray = '#7f7f7f',
    red = '#ff0000',
    green = '#00ff00',
    yellow = '#ffff00',
    blue = '#0000ff',
    magenta = '#ff00ff',
    cyan = '#00ffff',
    bright_red = '#ff5555',
    bright_green = '#55ff55',
    bright_yellow = '#ffff55',
    bright_blue = '#5555ff',
    bright_magenta = '#ff55ff',
    bright_cyan = '#55ffff',
  }

  local hl = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- Base
  hl('Normal', { fg = colors.white, bg = colors.black })
  hl('NormalFloat', { fg = colors.white, bg = colors.black })
  hl('NormalNC', { fg = colors.white, bg = colors.black })
  hl('CursorLine', { bg = '#1a1a1a' })
  hl('CursorLineNr', { fg = colors.yellow, bold = true })
  hl('LineNr', { fg = colors.gray })
  hl('SignColumn', { bg = colors.black })
  hl('VertSplit', { fg = colors.gray })
  hl('StatusLine', { fg = colors.black, bg = colors.white })
  hl('StatusLineNC', { fg = colors.gray, bg = colors.black })
  hl('Pmenu', { fg = colors.white, bg = colors.black })
  hl('PmenuSel', { fg = colors.black, bg = colors.cyan })
  hl('Visual', { bg = '#333333' })
  hl('Search', { fg = colors.black, bg = colors.yellow })
  hl('IncSearch', { fg = colors.black, bg = colors.green })
  hl('MatchParen', { fg = colors.yellow, bold = true })

  -- Syntax
  hl('Comment', { fg = colors.gray, italic = true })
  hl('Constant', { fg = colors.cyan })
  hl('String', { fg = colors.green })
  hl('Character', { fg = colors.green })
  hl('Number', { fg = colors.yellow })
  hl('Boolean', { fg = colors.yellow })
  hl('Float', { fg = colors.yellow })
  hl('Identifier', { fg = colors.cyan })
  hl('Function', { fg = colors.bright_blue })
  hl('Statement', { fg = colors.red })
  hl('Conditional', { fg = colors.red })
  hl('Repeat', { fg = colors.red })
  hl('Label', { fg = colors.magenta })
  hl('Operator', { fg = colors.white })
  hl('Keyword', { fg = colors.red })
  hl('Exception', { fg = colors.red })
  hl('PreProc', { fg = colors.magenta })
  hl('Include', { fg = colors.magenta })
  hl('Define', { fg = colors.magenta })
  hl('Macro', { fg = colors.magenta })
  hl('Type', { fg = colors.yellow })
  hl('StorageClass', { fg = colors.yellow })
  hl('Structure', { fg = colors.yellow })
  hl('Typedef', { fg = colors.yellow })
  hl('Special', { fg = colors.cyan })
  hl('SpecialChar', { fg = colors.cyan })
  hl('Tag', { fg = colors.red })
  hl('Delimiter', { fg = colors.white })
  hl('SpecialComment', { fg = colors.gray })
  hl('Debug', { fg = colors.red })
  hl('Underlined', { underline = true })
  hl('Bold', { bold = true })
  hl('Italic', { italic = true })
  hl('Error', { fg = colors.red, bold = true })
  hl('Todo', { fg = colors.yellow, bold = true })

  -- Diagnostics
  hl('DiagnosticError', { fg = colors.red })
  hl('DiagnosticWarn', { fg = colors.yellow })
  hl('DiagnosticInfo', { fg = colors.cyan })
  hl('DiagnosticHint', { fg = colors.gray })

  -- Git
  hl('DiffAdd', { fg = colors.green })
  hl('DiffChange', { fg = colors.yellow })
  hl('DiffDelete', { fg = colors.red })
  hl('DiffText', { fg = colors.bright_yellow })

  -- Treesitter
  hl('@variable', { fg = colors.white })
  hl('@variable.builtin', { fg = colors.cyan })
  hl('@function', { fg = colors.bright_blue })
  hl('@function.builtin', { fg = colors.cyan })
  hl('@keyword', { fg = colors.red })
  hl('@string', { fg = colors.green })
  hl('@number', { fg = colors.yellow })
  hl('@comment', { fg = colors.gray, italic = true })
  hl('@type', { fg = colors.yellow })
  hl('@constant', { fg = colors.cyan })
  hl('@operator', { fg = colors.white })
  hl('@punctuation', { fg = colors.white })
end

return M
