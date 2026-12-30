local hl = function(group, args)
  -- 0 means global namespace
  vim.api.nvim_set_hl(0, group, args)
end

local hl_fg = function(group, color)
  hl(group, {fg = color})
end

vim.cmd("source $VIMRUNTIME/colors/quiet.vim")

local colors = {
  purple = "#9f45ff",
  green  = "#1fc414",
  orange = "#c7881e",
  red    = "#de0235",
}

return {
  setup = function()
    hl_fg("Statement", colors.purple)
    hl_fg("Keyword", colors.red)
    hl_fg("Constant", colors.green)
    hl_fg("String", colors.orange)
  end
}
