local function is_repo(name, path)
    return name == ".git" and vim.fn.isdirectory(vim.fs.joinpath(path, name)) == 1
end

local function topmost(dir)
    local repo = vim.fs.root(dir, is_repo)
    local found = vim.fs.find("CMakeLists.txt", {
        path = dir,
        upward = true,
        limit = math.huge,
        stop = repo and vim.fs.dirname(repo),
    })
    return found[1] and vim.fs.dirname(found[#found])
end

return {
    find = function(opts)
        -- A directory listing (dir.lua) searches from the listed directory.
        local listing = vim.bo.filetype == "directory" and vim.api.nvim_buf_get_name(0)
        local source = vim.list_contains({ 'c', 'cpp' }, vim.fn.expand('%:e') )
        local starts = { listing or opts.dir, not source and vim.fn.getcwd() or nil }

        for _, dir in ipairs(starts) do
            local root = topmost(dir)
            if root then return root end
        end
    end
}
