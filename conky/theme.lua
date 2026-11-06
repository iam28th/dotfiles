-- Shared colors and fonts. Widgets load this with dofile and call theme.config / theme.text.
-- ${color0} titles, ${color1} values, ${color2} warnings, ${color3} bars.
-- In conky.text, @name expands to a font spec or a graph color (no leading #).

local theme = {
    color = {
        title = "dark orchid",
        text = "grey60",
        warn = "red",
        muted = "303030",
        accent = "467f77",
        down = "00ff00",
        up = "ff0000",
        window = "262524",
        shade = "black",
    },
    font = {
        body = "Liberation Mono:bold:size=15",
        heading = "Liberation Mono:bold:size=14",
        small = "Liberation Mono:bold:size=12",
        clock = "D3 Euronism:size=36",
    },
}

function theme.config(overrides)
    local cfg = {
        use_xft = true,
        font = theme.font.body,
        override_utf8_locale = true,
        update_interval = 1,
        total_run_times = 0,
        own_window = true,
        own_window_transparent = true,
        own_window_type = "override",
        own_window_hints = "undecorated,below,sticky,skip_taskbar,skip_pager",
        own_window_color = theme.color.window,
        double_buffer = true,
        draw_shades = false,
        draw_outline = false,
        draw_borders = false,
        draw_graph_borders = true,
        stippled_borders = 0,
        border_width = 1,
        default_color = theme.color.muted,
        default_shade_color = theme.color.shade,
        alignment = "top_left",
        no_buffers = true,
        uppercase = false,
        cpu_avg_samples = 2,
        net_avg_samples = 2,
        color0 = theme.color.title,
        color1 = theme.color.text,
        color2 = theme.color.warn,
        color3 = theme.color.accent,
    }
    for key, value in pairs(overrides or {}) do
        cfg[key] = value
    end
    return cfg
end

function theme.text(body)
    local tokens = {
        body = theme.font.body,
        heading = theme.font.heading,
        small = theme.font.small,
        clock = theme.font.clock,
        muted = theme.color.muted,
        accent = theme.color.accent,
        down = theme.color.down,
        up = theme.color.up,
    }
    return (body:gsub("@([%w_]+)", function(name)
        local value = tokens[name]
        if value == nil then
            error("unknown theme token @" .. name, 2)
        end
        return value
    end))
end

return theme
