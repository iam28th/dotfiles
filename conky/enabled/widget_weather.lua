local dir = debug.getinfo(1, "S").source:match("^@(.*/)") or "./"
local theme = dofile(dir .. "../theme.lua")

conky.config = theme.config({
    minimum_width = 310,
    minimum_height = 0,
    maximum_width = 460,
    draw_shades = true,
    stippled_borders = 8,
    alignment = "top_right",
    gap_x = 35,
    gap_y = 10,
    use_spacer = "right",
    text_buffer_size = 2048,
})

conky.text = theme.text([[
${color0}${font @heading}Weather${font}  ${color1}
${execi 1800 curl wttr.in/Moscow?format="%l:\n%C+%t+%w"}

${color0}${voffset 3}${font @heading}Network${font}
${color0}Down: ${color1}${downspeed wlp3s0}
${color1}${downspeedgraph wlp3s0 20,310 @muted @down}
${color0}Total down: ${color1}${totaldown wlp3s0}
${color0}Up: ${color1}${upspeed wlp3s0}
${color1}${upspeedgraph wlp3s0 20,310 @muted @up}
${color0}Total up: ${color1}${totalup wlp3s0}
${color0}Inbound connections: ${color1}${tcp_portmon 1 32767 count}
${color0}Outbound connections: ${color1}${tcp_portmon 32768 61000 count}
]])
