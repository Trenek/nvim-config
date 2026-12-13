local function parent(count)
    vim.cmd.normal((count > 0 and count or '') .. vim.keycode('<Plug>(nvim-dir-up)'))
end

local function goToZipDirectory()
    local zipFolder = vim.b.nvim_zip.path:match('^.*/') or ''
    local zipFile = vim.b.nvim_zip.path:match('[^/]+$')

    vim.cmd.edit(vim.fn.fnameescape(vim.b.nvim_zip.source))
    vim.b.nvim_zip = vim.tbl_extend('force', vim.b.nvim_zip, {
        pending_prefix = zipFolder
    })
    require('nvim.dir').open(0, vim.api.nvim_buf_get_name(0), require('nvim.zip'), {
        name = zipFile,
        dir = false
    })
end

return function()
    local count = vim.v.count

    if count == 1 or vim.b.nvim_dir or not vim.b.nvim_zip then
        parent(count)
    else
        goToZipDirectory()

        if count > 2 then
            parent(count - 1)
        elseif count == 2 then
            parent(0)
        end
    end
end
