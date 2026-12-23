local function diagnostics(buf)
    return vim.diagnostic.status(buf)
end

local function lspClients(buf)
    local result = ""
    local clients = vim.lsp.get_clients({ bufnr = buf })

    if #clients ~= 0 then
        local names = vim.tbl_map(function(c) return c.name end, clients)
        local formated = table.concat(names, ", ")

        result = string.format("%%#MatchParen#" .. " %s" .. "%%*", formated)
    end

    return result
end

return function()
    local win = vim.g.statusline_winid
    local buf = vim.api.nvim_win_get_buf(win)

    return table.concat({
        diagnostics(buf), "  ",
        lspClients(buf),
    })
end
