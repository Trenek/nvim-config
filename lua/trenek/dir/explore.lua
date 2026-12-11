---@param split? 'vsplit'|'split'
local function explore(split)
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

local opts = {
    nargs = '?',
    complete = 'dir',
    bar = true,
    desc = 'Directory listing'
}

vim.api.nvim_create_user_command('Explore', explore(nil), opts)
vim.api.nvim_create_user_command('Vexplore', explore('vsplit'), opts)
vim.api.nvim_create_user_command('Hexplore', explore('split'), opts)
