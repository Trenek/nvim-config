local util = require("overseer.cmake.util")

return {
    request = function(build_dir)
        local query = vim.fs.joinpath(build_dir, ".cmake/api/v1/query")

        vim.fn.mkdir(query, "p")
        vim.fn.writefile({}, vim.fs.joinpath(query, "codemodel-v2"))
    end,

    list = function(build_dir)
        local ret = {}
        local reply = vim.fs.joinpath(build_dir, ".cmake/api/v1/reply")

        for file in vim.fs.dir(reply) do
            local target = file:match("^target%-") and vim.json.decode(util.read(vim.fs.joinpath(reply, file)))
            if target and target.type == "EXECUTABLE" and target.artifacts and not target.imported then
                local path = target.artifacts[1].path
                ret[target.name] = vim.fn.isabsolutepath(path) == 1 and path or vim.fs.joinpath(build_dir, path)
            end
        end

        return ret
    end,
}
