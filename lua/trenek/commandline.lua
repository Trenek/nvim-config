local groups = {
    ["VISUAL"]       = "Statement",
    ["VISUAL LINE"]  = "Statement",
    ["VISUAL BLOCK"] = "Statement",
    ["SELECT"]       = "Statement",
    ["SELECT LINE"]  = "Statement",
    ["SELECT BLOCK"] = "Statement",

    ["REPLACE"]      = "DiagnosticError",
    ["(replace)"]    = "DiagnosticError",
    ["VREPLACE"]     = "DiagnosticError",
    ["(vreplace)"]   = "DiagnosticError",

    ["INSERT"]       = "String",
    ["(insert)"]     = "String",

    ["TERMINAL"]     = "Special",
    ["(terminal)"]   = "Special",
}

local function setColors()
    vim.api.nvim_set_hl(0, "CmdlineMode", { reverse = true, bold = true })
end

setColors()

vim.api.nvim_create_autocmd("ColorScheme", { callback = setColors })

local msgs = require("vim._core.ui2.messages")
local msg_showmode = msgs.msg_showmode

local pill = function(name)
    local color = groups[name]

    return {
        { 0, "", color },
        { 0, " " .. name .. " ", { color, "CmdlineMode" } },
        { 0, "", color },
    }
end

msgs.msg_showmode = function(content)
    local chunk = content[1]
    local name, rest = (chunk and chunk[2] or ""):match("^%-%- (.-) %-%-(.*)$")

    if groups[name] then
        return msg_showmode(vim.list_extend(pill(name), {
            { chunk[1], rest, chunk[3] },
        }))
    end

    return msg_showmode(content)
end
