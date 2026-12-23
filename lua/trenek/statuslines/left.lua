local function windowNumber(win)
    return "%#PmenuBorder#" .. vim.api.nvim_win_get_number(win) .. "%*"
end

local function fileName(buf)
    local name = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(buf), ":t")
    if name == "" then name = "[No Name]" end

    local icon = ""
    local ok, mini_icons = pcall(require, "mini.icons")
    if ok then
        icon = mini_icons.get("file", name) .. " "
    end

    return icon .. "%#Normal#" .. name .. "%*"
end

local function bufferNumber(buf)
    return "%#ComplHint#(" .. buf .. ")" .. "%*"
end

local function fileStatus(buf)
    local flags = ""
    if vim.bo[buf].readonly or not vim.bo[buf].modifiable then flags = flags .. " %#DiagnosticError#" end
    if vim.bo[buf].modified then flags = flags .. " %#DiagnosticWarn#●" end

    return flags .. "%*"
end

return function()
    local win = vim.g.statusline_winid
    local buf = vim.api.nvim_win_get_buf(win)

    return table.concat({
        windowNumber(win), " ",
        fileName(buf), " ",
        bufferNumber(buf),
        fileStatus(buf),
    })
end
