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

local function cmake(root)
    local dir = vim.fs.joinpath(root, 'build')
    return {
        name = 'CMake: Build & Debug',
        program = function()
            local target = require('overseer.cmake.state').load(dir)
            return require('overseer.cmake.targets').list(dir)[target] or dap.ABORT
        end,
        cwd = dir,
        preLaunchTask = 'CMake: Build',
    }
end

local function single(lang)
    local dir = vim.fn.expand('%:p:h')
    return {
        name = lang .. ': Compile & Debug',
        program = vim.fs.joinpath(dir, 'build', vim.fn.expand('%:t:r') .. '.exe'),
        cwd = dir,
        preLaunchTask = lang .. ': Compile File',
    }
end

dap.providers.configs.overseer = function(bufnr)
    local lang = ({ c = 'C', cpp = 'C++' })[vim.bo[bufnr].filetype]
    if not lang then return {} end

    local root = require('overseer.cmake.root').find({ dir = vim.fn.expand('%:p:h') })
    local config = root and cmake(root) or single(lang)

    return {
        vim.tbl_extend('error', config, {
            type = 'codelldb',
            request = 'launch',
            console = 'integratedTerminal',
        }),
    }
end

vim.keymap.set('n', '<F5>', dap.continue)
vim.keymap.set('n', '<F9>', dap.toggle_breakpoint)
vim.keymap.set('n', '<F10>', dap.step_over)
vim.keymap.set('n', '<F11>', dap.step_into)
vim.keymap.set('n', '<F12>', dap.step_out)
vim.keymap.set('n', '<leader>du', dapui.toggle)
