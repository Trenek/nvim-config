local function windowNumber(win)
    return "%#PmenuBorder#" .. vim.api.nvim_win_get_number(win) .. "%*"
end

local function fileName(buf)
    local path = vim.api.nvim_buf_get_name(buf)
    local category = vim.fn.isdirectory(path) == 1 and "directory" or "file"
    local name = vim.fs.basename(vim.fs.normalize(path)):gsub("%%", "%%%%") -- gsub to fix file names

    local icon = require("mini.icons").get(category, name) .. " "

    return icon .. "%#Normal#" .. name .. "%*"
end

local function bufferNumber(buf)
    return "%#ComplHint#(" .. buf .. ")" .. "%*"
end

local function fileStatus(buf)
    local readonly = (vim.bo[buf].readonly or not vim.bo[buf].modifiable) and " %#DiagnosticError#" or ""
    local modified = vim.bo[buf].modified and " %#DiagnosticWarn#●" or ""

    return readonly .. modified .. "%*"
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
