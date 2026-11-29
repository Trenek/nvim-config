local util = require("overseer.cmake.util")

return {
    load = function(build_dir)
        local cache = util.read(vim.fs.joinpath(build_dir, "CMakeCache.txt"))
        return cache:match("\nOVERSEER_TARGET:INTERNAL=([^\r\n]+)")
    end;

    save_cmd = function(ctx, target)
        return {
            "cmake", "-S", ctx.root, "-B", ctx.build_dir,
            "-DOVERSEER_TARGET:INTERNAL=" .. target,
        }
    end
}
