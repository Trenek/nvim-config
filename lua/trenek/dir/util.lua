local api = vim.api
local fs = vim.fs

local function notify(msg, level)
    vim.notify('dir: ' .. msg, level)
end

local function doesExists(path)
    return vim.uv.fs_lstat(path) ~= nil
end

---@class trenek.dir.Entry
---@field name string
---@field path string

---@return trenek.dir.Entry[]
local function entries(buf, first, last)
    local dir = api.nvim_buf_get_name(buf)
    local out = {}

    for _, line in ipairs(api.nvim_buf_get_lines(buf, first - 1, last, false)) do
        local name = line:gsub('%z', '\n'):match('^([^/]+)/?$')

        out[#out + 1] = name and { name = name, path = fs.joinpath(dir, name) } or nil
    end

    return out
end

local function resolve(dir, input)
    local path = fs.normalize(input)
    return vim.startswith(path, '/') and path or fs.normalize(fs.joinpath(dir, path))
end

local function getCorrespondingBuffers(path)
    return vim.tbl_filter(function(b)
        local name = api.nvim_buf_get_name(b)
        return name == path or vim.startswith(name, path .. '/')
    end, api.nvim_list_bufs())
end

local function getModifiedBufferName(path)
    local b = vim.iter(getCorrespondingBuffers(path)):find(function(b)
        return vim.bo[b].modified
    end)
    return b and vim.fn.fnamemodify(api.nvim_buf_get_name(b), ':~:.')
end

local function reloadOtherListings()
    local reload = function()
        vim.cmd('silent keepjumps edit')
    end

    for buf in vim.iter(api.nvim_list_bufs()) do
        local cond = (
            buf ~= api.nvim_get_current_buf() and
            vim.b[buf].nvim_dir and
            doesExists(api.nvim_buf_get_name(buf))
        )

        if cond then
            pcall(api.nvim_buf_call, buf, reload)
        end
    end
end

local function refresh(path)
    reloadOtherListings()

    local dir = api.nvim_buf_get_name(0)
    local top = path and (fs.relpath(dir, path) or ''):match('^[^/]+')

    if vim.b.nvim_dir then
        require('nvim.dir').open(0, dir, require('nvim.dir.fs'), top and {
            name = top,
            dir = vim.fn.isdirectory(fs.joinpath(dir, top)) == 1
        })
    end
end

return {
    yanked = {},
    notify = notify,
    doesExists = doesExists,
    entries = entries,
    resolve = resolve,
    getCorrespondingBuffers = getCorrespondingBuffers,
    getModifiedBufferName = getModifiedBufferName,
    refresh = refresh,
}
