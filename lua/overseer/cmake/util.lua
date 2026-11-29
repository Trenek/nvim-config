return {
    read = function(path)
        local ok, lines = pcall(vim.fn.readfile, path)
        return ok and table.concat(lines, "\n") or ""
    end
}
