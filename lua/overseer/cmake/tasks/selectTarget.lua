local TAG = require('overseer').TAG
local state = require("overseer.cmake.state")
local targets = require("overseer.cmake.targets")

local function pick(ctx)
    local choices = vim.fn.sort(vim.tbl_keys(targets.list(ctx.build_dir)))
    if #choices == 0 then
        vim.notify("CMake: no targets, use 'CMake: Configure' first", vim.log.levels.ERROR)
        return
    end

    vim.ui.select(choices, {
        prompt = "CMake target (current: " .. (state.load(ctx.build_dir) or "none") .. ")",
    }, function(choice)
        if not choice then return end
        require("overseer").new_task({
            name = "CMake: Target " .. choice,
            cmd = state.save_cmd(ctx, choice),
            cwd = ctx.root,
        }):start()
    end)
end

return function(ctx)
    return {
        name = "CMake: Select Target",
        builder = function()
            vim.schedule(function() pick(ctx) end)
            return {
                name = "CMake: Select Target",
                cmd = { "true" },
                cwd = ctx.root,
                components = {
                    "on_exit_set_status",
                    { "on_complete_dispose", timeout = 1, require_view = {} },
                },
            }
        end,
        tags = { TAG.SELECT },
    }
end
