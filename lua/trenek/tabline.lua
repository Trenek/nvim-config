local function setColors()
    local bg = vim.api.nvim_get_hl(0, { name = "CursorLine" }).bg

    vim.api.nvim_set_hl(0, "TabLineSel", { fg = "#00CC00", bg = bg, bold = true })
    vim.api.nvim_set_hl(0, "TabLine", { fg = "#990000", bg = "NONE" })
    vim.api.nvim_set_hl(0, "TabLineFill", { bg = "NONE" })
    vim.api.nvim_set_hl(0, "TabLineIndexSel", { fg = "#00CCCC", bg = bg, bold = true })
    vim.api.nvim_set_hl(0, "TabLineIndex", { fg = "#990099", bg = "NONE" })
    vim.api.nvim_set_hl(0, "TabLineStatus", { fg = "#FF4400", bg = "NONE", bold = true })
    vim.api.nvim_set_hl(0, "TabLineStatusSel", { fg = "#FFAA00", bg = bg, bold = true })
end

setColors()
vim.api.nvim_create_autocmd("ColorScheme", { callback = setColors })

local width = vim.fn.strdisplaywidth

local function tabInfo(nr, tabpage)
    local buf = vim.api.nvim_win_get_buf(vim.api.nvim_tabpage_get_win(tabpage))

    local path = vim.api.nvim_buf_get_name(buf)
    local category = vim.fn.isdirectory(path) == 1 and "directory" or "file"
    local name = vim.fs.basename(vim.fs.normalize(path))

    local icon = require("mini.icons").get(category, name)

    return { nr = nr, name = name, icon = icon, modified = vim.bo[buf].modified }
end

local function fileIcon(t)
    return t.icon ~= "" and t.icon .. " " or ""
end

local function fileStatus(t)
    return t.modified and "● " or ""
end

local function label(t, selected)
    local tablineIndex = "%#TabLineIndex" .. (selected and "Sel" or "") .. "#"
    local tabline = "%#TabLine" .. (selected and "Sel" or "") .. "#"
    local tablineStatus = "%#TabLineStatus" .. (selected and "Sel" or "") .. "#"

    return table.concat({
        "%", t.nr, "T", -- mouse teleportation
        tablineIndex, " ", t.nr, " ",
        tabline, fileIcon(t),
        t.name:gsub("%%", "%%%%"), ' ', -- gsub to fix file names
        tablineStatus, fileStatus(t),
    })
end

local function labelWidth(t)
    return 1 + #tostring(t.nr) + 1 + width(fileIcon(t) .. t.name .. ' ' .. fileStatus(t))
end

local function getMinimalNeededSpace(tabs)
    local result = 0

    for _, t in ipairs(tabs) do
        result = result + labelWidth(t) - width(t.name)
    end

    return result
end

local function reduceNames(tabs, current)
    local currentLength = labelWidth(tabs[current])

    local space = vim.o.columns - currentLength
    local needed = getMinimalNeededSpace(tabs) + width(tabs[current].name)
    local free = math.max(0, space - needed)

    local localMax = math.floor(free / math.max(1, #tabs - 1))

    for _, t in ipairs(tabs) do
        if t.nr ~= current and width(t.name) > localMax then
            t.name = vim.fn.strcharpart(t.name, 0, localMax - 1) .. "…"
        end
    end
end

local function getVisibleRange(tabs, current)
    local used = 0
    local widths = {}

    local first = 1
    local last = #tabs

    local hiddenLeft = 0
    local hiddenRight = 0

    for i, t in ipairs(tabs) do
        widths[i] = labelWidth(t)
        used = used + widths[i]
    end

    while first < last and used + hiddenLeft + hiddenRight > vim.o.columns do
        if current - first > last - current then
            used = used - widths[first]
            first = first + 1

            hiddenLeft = 5
        else
            used = used - widths[last]
            last = last - 1

            hiddenRight = 5
        end
    end

    return first, last
end

return function()
    local current = vim.fn.tabpagenr()
    local tabs = {}

    for nr, tabpage in ipairs(vim.api.nvim_list_tabpages()) do
        tabs[nr] = tabInfo(nr, tabpage)
    end

    reduceNames(tabs, current)
    local first, last = getVisibleRange(tabs, current)

    local result = ""
    for i = first, last do
        result = result .. label(tabs[i], i == current)
    end

    return
           (first > 1 and "%#TabLine# <-- " or "")
        .. result
        .. (last < #tabs and "%#TabLine# --> " or "")
        .. "%T"
        .. "%#TabLineFill#"
end
