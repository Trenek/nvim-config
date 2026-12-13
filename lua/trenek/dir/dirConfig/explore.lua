return function(split)
  return function(opts)
    if split then
      vim.cmd[split]({ mods = opts.smods })
    end

    if opts.args ~= '' then
      vim.cmd.edit(vim.fn.fnameescape(vim.fs.normalize(opts.args)))
    elseif not vim.b.nvim_dir then
      vim.cmd.normal(vim.keycode('<Plug>(nvim-dir-up)'))
    end
  end
end
