local TAG = require('overseer').TAG
local util = require("overseer.cmake.util")

local function utils(build_dir)
    local ret = {}
    local reply = vim.fs.joinpath(build_dir, ".cmake/api/v1/reply")

    for file in vim.fs.dir(reply) do
        local target = file:match("^target%-") and vim.json.decode(util.read(vim.fs.joinpath(reply, file)))
        if target and target.type == "UTILITY" then
            table.insert(ret, target.name)
        end
    end

    table.sort(ret)
    return ret
end

local function pick(ctx)
    local choices = utils(ctx.build_dir)

    vim.ui.select(choices, {
        prompt = "CMake utility target",
    }, function(chosen)
        if chosen ~= nil then
            require("overseer").new_task({
                name = "CMake: Util " .. chosen,
                cmd = { "cmake", "--build", ctx.build_dir, "--target", chosen },
                cwd = ctx.root,
                components = {
                    "default",
                },
            }):start()
        end
    end)
end

return function(ctx)
    return {
        name = "CMake: Utils",
        builder = function()
            pick(ctx)
            return {
                name = "CMake: Utils",
                cmd = { "true" },
                cwd = ctx.root,
                components = {
                    "on_exit_set_status",
                    { "on_complete_dispose", timeout = 1, require_view = {} },
                },
            }
        end,
        tags = { TAG.UTILS },
    }
end
