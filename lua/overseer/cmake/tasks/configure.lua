local targets = require('overseer.cmake.targets')

local function getOS()
	-- ask LuaJIT first
	if jit then
		return jit.os
	end

	local fh, _ = assert(io.popen('uname -o 2>/dev/null', 'r'))
    local osname
    if fh then
        osname = fh:read()
    end

	return osname or 'Windows'
end

local function chooseGenerator(table)
    if getOS() == 'Windows' then
        table.insert(table, '-G')
        table.insert(table, 'MinGW Makefiles')
    end

    return table
end

return function(ctx)
    return {
        name = 'CMake: Configure',
        params = {
            build_type = {
                type = 'enum',
                choices = { 'Debug', 'Release', 'RelWithDebInfo' },
                default = 'Debug',
            },
        },
        builder = function(params)
            targets.request(ctx.build_dir)
            return {
                cmd = { 'cmake' },
                cwd = ctx.root,
                args = chooseGenerator {
                    '-S', ctx.root,
                    '-B', ctx.build_dir,
                    '-DCMAKE_BUILD_TYPE=' .. params.build_type,
                    '-DCMAKE_EXPORT_COMPILE_COMMANDS=ON',
                },
                components = {
                    { "on_output_quickfix", open_on_exit = "failure" },
                    "default",
                },
            }
        end,
    }
end
