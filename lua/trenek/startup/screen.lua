local M = {}

local ns = vim.api.nvim_create_namespace('trenek.startup')

local function mayShow()
    local isNonFloating = function(w)
        return vim.api.nvim_win_get_config(w).relative == ''
    end

    local wins = vim.tbl_filter(isNonFloating, vim.api.nvim_tabpage_list_wins(0))
    local cur = vim.api.nvim_get_current_win()

    return (
        #wins == 1 and
        wins[1] == 1000 and
        (cur == 1000 or not isNonFloating(cur)) and
        vim.api.nvim_win_get_buf(1000) == 1 and
        vim.api.nvim_buf_get_name(1) == '' and
        table.concat(vim.api.nvim_buf_get_lines(1, 0, 2, false), '\n') == ''
    )
end

local function getFittingScreen(screens, size)
    local fittingCheck = function(l)
        return l.width <= size.width
    end

    local startingRow = 0
    local i = 0

    repeat
        i = i + 1

        startingRow = math.floor((size.height - #screens[i] + 1) / 2)
        local fits = vim.iter(screens[i]):all(fittingCheck)
    until (startingRow >= 1 and fits) or i == #screens

    return startingRow, screens[i]
end

local function buildScreen(layouts, size)
    local result = {}

    local startingRow, screen = getFittingScreen(layouts, size)
    local emptyLine = { vim.opt_local.fillchars:get().eob or '~', 'EndOfBuffer' }

    for _ = 1, startingRow - 1 do table.insert(result, { emptyLine }) end

    for _, line in ipairs(screen) do
        local startingCol = math.floor((size.width - line.width) / 2)

        table.insert(result, {
            emptyLine,
            { (' '):rep(startingCol - 1) },
            unpack(line.chunks)
        })
    end

    for _ = startingRow + #screen, size.height - 1 do table.insert(result, { emptyLine }) end

    return result
end

M.setup = function(layoutFun)
    vim.opt.shortmess:append('I')

    vim.api.nvim_create_autocmd('VimEnter', {
        once = true,
        callback = function()
            if not mayShow() then return end

            local layouts = layoutFun()
            local size = {
                width = 0,
                height = 0
            }
            local lines = nil

            vim.api.nvim_set_decoration_provider(ns, {
                on_start = function()
                    if not mayShow() then
                        if vim.api.nvim_buf_is_valid(1) then
                            vim.api.nvim_buf_clear_namespace(1, ns, 0, -1)
                        end

                        vim.api.nvim_set_decoration_provider(ns, {})
                    else
                        local newSize = {
                            width = vim.api.nvim_win_get_width(1000),
                            height = vim.api.nvim_win_get_height(1000)
                        }

                        if size ~= newSize then
                            size = newSize
                            lines = buildScreen(layouts, size)
                            vim.api.nvim_buf_clear_namespace(1, ns, 0, -1)
                        end

                        if lines and not vim.api.nvim_buf_get_extmark_by_id(1, ns, 1, {})[1] then
                            vim.api.nvim_buf_set_extmark(1, ns, 0, 0, {
                                id = 1,
                                virt_lines = lines,
                                virt_lines_leftcol = true
                            })
                        end
                    end
                end,
            })
        end,
    })
end

return M
