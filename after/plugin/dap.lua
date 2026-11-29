local dap = require('dap')
local dapui = require('dapui')

vim.fn.sign_define('DapBreakpoint', {text='🛑', texthl='', linehl='', numhl=''})
vim.fn.sign_define('DapStopped', {text='🟢', texthl='', linehl='', numhl=''})

dapui.setup()

dap.listeners.before.attach.dapui_config = function() dapui.open() end
dap.listeners.before.launch.dapui_config = function() dapui.open() end
dap.listeners.before.event_terminated.dapui_config = function() dapui.close() end
dap.listeners.before.event_exited.dapui_config = function() dapui.close() end

dap.adapters.codelldb = {
    type = 'server',
    port = '${port}',
    executable = {
        command = vim.fs.joinpath(vim.fn.stdpath('data'), '/mason/bin/codelldb'),
        args = { '--port', '${port}' },
    },
}

local function build_dir()
    return vim.fs.root(0, 'build/CMakeCache.txt') or vim.fs.joinpath(vim.fn.getcwd(), 'build')
end

local function program()
    local dir = build_dir()
    local target = require('overseer.cmake.state').load(dir)
    return require('overseer.cmake.targets').list(dir)[target] or dap.ABORT
end

dap.configurations.cpp = {
    {
        name = 'CMake: Build & Debug',
        type = 'codelldb',
        request = 'launch',
        program = program,
        cwd = build_dir,
        preLaunchTask = 'CMake: Build',
        console = 'integratedTerminal',
    },
}

dap.configurations.c = dap.configurations.cpp

vim.keymap.set('n', '<F5>', dap.continue)
vim.keymap.set('n', '<F9>', dap.toggle_breakpoint)
vim.keymap.set('n', '<F10>', dap.step_over)
vim.keymap.set('n', '<F11>', dap.step_into)
vim.keymap.set('n', '<F12>', dap.step_out)
vim.keymap.set('n', '<leader>du', dapui.toggle)
