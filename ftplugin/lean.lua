if not package.loaded['lean'] then
    vim.cmd.packadd('lean.nvim')

    vim.api.nvim_exec_autocmds('FileType', { buffer = vim.api.nvim_get_current_buf() })
end
