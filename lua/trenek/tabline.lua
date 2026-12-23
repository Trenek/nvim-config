local function setColors()
    local bg = vim.api.nvim_get_hl(0, { name = "CursorLine" }).bg

    vim.api.nvim_set_hl(0, "TabLineSel", { fg = "#00CC00", bg = bg, bold = true })
    vim.api.nvim_set_hl(0, "TabLine", { fg = "#990000", bg = "NONE" })
    vim.api.nvim_set_hl(0, "TabLineFill", { bg = "NONE" })
    vim.api.nvim_set_hl(0, "TabLineIndexSel", { fg = "#00CCCC", bg = bg, bold = true })
    vim.api.nvim_set_hl(0, "TabLineIndex", { fg = "#990099", bg = "NONE" })
end

setColors()
vim.api.nvim_create_autocmd("ColorScheme", { callback = setColors })

local function tabInfo(i)
    local buf = vim.fn.tabpagebuflist(i)[vim.fn.tabpagewinnr(i)]
    local path = vim.fn.bufname(buf)
    local name = path ~= "" and vim.fn.fnamemodify(path, ":t") or "[No Name]"
    local icons = require('mini.icons')

    return {
        name = name,
        icon = path ~= "" and icons.get("file", name) .. " " or "",
        mod = vim.bo[buf].modified and " ●" or "",
    }
end

return function()
    local count = vim.fn.tabpagenr("$")
    local current = vim.fn.tabpagenr()

    local parts = {}

    for i = 1, count do
        local info = tabInfo(i)
        local sel = i == current and "Sel" or ""

        local tabLineIndex = string.format("%%#TabLineIndex%s#", sel)
        local tabLine = string.format("%%#TabLine%s#", sel)

        table.insert(parts, table.concat({
            tabLineIndex, " ", i, " ",
            tabLine, info.icon, info.name:gsub("%%", "%%%%"), info.mod, " ",
        }))
    end

    return table.concat(parts) .. "%#TabLineFill#"
end
