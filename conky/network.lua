local interface
local next_check = 0
local sampled_at
local received, sent = 0, 0
local down, up = 0, 0

local function read_number(path)
    local file = io.open(path, "r")
    if not file then return nil end
    local value = file:read("*n")
    file:close()
    return value
end

local function connected_interface()
    local command = io.popen("LC_ALL=C nmcli -t -e no -f DEVICE,TYPE,STATE device status 2>/dev/null")
    if not command then return nil end
    local wifi, ethernet
    for line in command:lines() do
        local name, kind, state = line:match("^([%w_.%-]+):([^:]+):([^:]+)$")
        if state == "connected" or state == "connected (externally)" then
            if kind == "ethernet" and (not ethernet or name < ethernet) then
                ethernet = name
            elseif kind == "wifi" and (not wifi or name < wifi) then
                wifi = name
            end
        end
    end
    if command:close() then return ethernet or wifi end
end

function conky_network_sample()
    local now = read_number("/proc/uptime")
    if not now then
        sampled_at, down, up = nil, 0, 0
        return ""
    end
    if now >= next_check then
        local selected = connected_interface()
        if selected ~= interface then sampled_at = nil end
        interface = selected
        next_check = now + 5
    end

    local rx, tx
    if interface then
        local path = "/sys/class/net/" .. interface .. "/statistics/"
        rx = read_number(path .. "rx_bytes")
        tx = read_number(path .. "tx_bytes")
    end

    down, up = 0, 0
    if rx ~= nil and tx ~= nil then
        if sampled_at and now > sampled_at and rx >= received and tx >= sent then
            down = (rx - received) / (now - sampled_at)
            up = (tx - sent) / (now - sampled_at)
        end
        received, sent, sampled_at = rx, tx, now
        return "1"
    end
    sampled_at = nil
    return ""
end

local function format_bytes(bytes)
    for _, unit in ipairs({ "B", "KiB", "MiB", "GiB", "TiB" }) do
        if bytes < 1024 or unit == "TiB" then
            return ("%.1f %s"):format(bytes, unit)
        end
        bytes = bytes / 1024
    end
end

function conky_network_down() return down end
function conky_network_up() return up end
function conky_network_down_text() return format_bytes(down) .. "/s" end
function conky_network_up_text() return format_bytes(up) .. "/s" end
function conky_network_received() return format_bytes(received) end
function conky_network_sent() return format_bytes(sent) end
