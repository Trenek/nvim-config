local wordCount = function(win)
  local counts = vim.api.nvim_win_call(win, vim.fn.wordcount)
  local quantity = win == vim.api.nvim_get_current_win() and counts.visual_words or counts.words

  return string.format("Word Count: %3d", quantity)
end

return function()
    return table.concat({
        ' ',
        require('trenek.statuslines.left')(),
        '%<', '%=',
        wordCount(vim.g.statusline_winid), ' ',
        require('trenek.statuslines.right')(),
    })
end
