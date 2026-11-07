local dir = debug.getinfo(1, "S").source:match("^@(.*/)") or "./"
local theme = dofile(dir .. "../theme.lua")

conky.config = theme.config({
    alignment = "bottom_left",
    minimum_width = 460,
    minimum_height = 5,
    maximum_width = 460,
    border_inner_margin = 5,
    gap_x = 35,
    gap_y = 35,
    use_spacer = "right",
    text_buffer_size = 4096,
})

conky.text = theme.text([[
${color0}${execp conkyRhythmbox --template=~/.config/conky/.conkyRhythmbox.template}
${voffset 12}${color1}${execi 10 lsblk}
]])
