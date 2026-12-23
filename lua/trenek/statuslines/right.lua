local function rowColumn()
    return "%#LineNr#%4l" .. "%#NonText#-" .. "%#LineNr#%-3c"
end

local function filePercentage()
    return "%#StatusLineNC# " .. "%P" .. "%*"
end

return function()
    return table.concat({
        rowColumn(), " ",
        "%#NonText#|", " ",
        filePercentage(), " "
    })
end
