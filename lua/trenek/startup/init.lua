local screen = require('trenek.startup.screen')

local function buildMonochrom(section)
    local lines = {}

    for _, text in ipairs(section.lines) do
        table.insert(lines, {
            chunks = { { text, section.hl } },
            width = vim.fn.strdisplaywidth(text)
        })
    end

    return lines
end

local function buildLine(content)
    local result = ''

    for _, piece in ipairs(content) do
        result = result .. piece[1]
    end

    return {
        chunks = content,
        width = vim.fn.strdisplaywidth(result)
    }
end

local buildCommand = function(command, desc)
    local type = { 'type  ' }
    local colon = { ':', 'SpecialKey' }
    local commandBlock = { command, 'Identifier' }
    local enter = { '<Enter>', 'SpecialKey' }

    local length = #type[1] + #colon[1] + #command + #enter[1]
    local spaces = { (' '):rep(28 - length) }

    local descBlock = { desc }
    local spaces2 = { (' '):rep(16 - #desc) }

    return buildLine { type, colon, commandBlock, enter, spaces, descBlock, spaces2 }
end

local buildMarkHint = function(marks, desc)
    local type = { 'type  ' }

    local markLength = 0
    local markBlocks = vim.tbl_map(function(mark)
        markLength = markLength + #mark
        return { mark, 'Identifier' }
    end, marks)
    local comma = { ', ', 'SpecialKey' }

    local length = #type[1] + markLength + (#marks - 1) * #comma[1]
    local spaces = { (' '):rep(28 - length) }

    local descBlock = { desc }
    local spaces2 = { (' '):rep(16 - #desc) }

    local result = { type }

    table.insert(result, markBlocks[1])

    for i = 2, #marks do
        table.insert(result, comma)
        table.insert(result, markBlocks[i])
    end

    table.insert(result, spaces)
    table.insert(result, descBlock)
    table.insert(result, spaces2)

    return buildLine(result)
end

screen.setup(function()
    local version = vim.version()
    local major = version.major
    local minor = version.minor

    local banner = buildMonochrom {
        hl = 'Statement',
        lines = require('trenek.startup.banners')()
    }

    local quote = buildMonochrom {
        hl = 'Number',
        lines = require('trenek.startup.quotes')()
    }

    local versionBlock = buildMonochrom {
        hl = 'String',
        lines = {
            vim.fn.execute('version'):match('NVIM [^\n]+')
        }
    }

    local info = {
        buildLine { { '────────────────────────────────────────────', 'NonText' } },
        buildLine { { 'Nvim is open source and freely distributable' } },
        buildLine { { 'https://neovim.io/#chat' } },
        buildLine { { '────────────────────────────────────────────', 'NonText' } },
        buildCommand('help nvim', 'if you are new!'),
        buildCommand('checkhealth', 'to optimize Nvim'),
        buildCommand('q', 'to exit'),
        buildCommand('help', 'for help'),
        buildMarkHint({ [['S]], [['T]], [['P]] }, 'to config jump'),
        buildLine { { '────────────────────────────────────────────', 'NonText' } },
        buildCommand('help news', ('for v%s.%s notes'):format(major, minor)),
        buildLine { { '────────────────────────────────────────────', 'NonText' } },
        buildLine { { 'Help poor children in Uganda!' } },
        buildCommand('help Kuwasha', 'for information'),
    }

    local newLine = buildMonochrom {
        lines = { '' }
    }

    local tooSmall = {
        buildMonochrom { lines = { 'me very smol :(' } },
        buildMonochrom { lines = { ':(' } },
    }

    local flatten = function(arr) return vim.iter(arr):flatten():totable() end

    return {
        flatten { banner, newLine, versionBlock, info, newLine, quote },
        flatten { versionBlock, info, newLine, quote },
        flatten { versionBlock, info },
        quote,
        tooSmall[1],
        tooSmall[2],
    }
end)
