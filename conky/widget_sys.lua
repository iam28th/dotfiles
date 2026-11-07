local dir = debug.getinfo(1, "S").source:match("^@(.*/)") or "./"
local theme = dofile(dir .. "../theme.lua")

conky.config = theme.config({
    minimum_width = 350,
    minimum_height = 0,
    maximum_width = 350,
    border_width = 0,
    gap_x = 10,
    gap_y = 200,
    uppercase = true,
})

conky.text = theme.text([[
${font @heading}${color0}Cpu 1:${color1}  ${cpu cpu1}%
${color1}${cpugraph cpu1 20,350 @muted @accent}
${color0}Cpu 2:${color1}  ${cpu cpu2}%
${color1}${cpugraph cpu2 20,350 @muted @accent}
${color0}Ram used:${color1} $mem / $memmax
${color0}Swap used:${color1} $swap / $swapmax
${color0}Name${goto 170}PID${goto 220}CPU%${goto 285}MEM
      ${font @body}Cpu${color1}${font @small}
${top name 1}${goto 170}${top pid 1}${goto 220}${top cpu 1}${goto 285}${top mem_res 1}
${top name 2}${goto 170}${top pid 2}${goto 220}${top cpu 2}${goto 285}${top mem_res 2}
${top name 3}${goto 170}${top pid 3}${goto 220}${top cpu 3}${goto 285}${top mem_res 3}
${top name 4}${goto 170}${top pid 4}${goto 220}${top cpu 4}${goto 285}${top mem_res 4}
${top name 5}${goto 170}${top pid 5}${goto 220}${top cpu 5}${goto 285}${top mem_res 5}
${color0}${font @body}      Mem${color1}${font @small}
${top_mem name 1}${goto 170}${top_mem pid 1}${goto 220}${top_mem cpu 1}${goto 285}${top_mem mem_res 1}
${top_mem name 2}${goto 170}${top_mem pid 2}${goto 220}${top_mem cpu 2}${goto 285}${top_mem mem_res 2}
${top_mem name 3}${goto 170}${top_mem pid 3}${goto 220}${top_mem cpu 3}${goto 285}${top_mem mem_res 3}
${top_mem name 4}${goto 170}${top_mem pid 4}${goto 220}${top_mem cpu 4}${goto 285}${top_mem mem_res 4}
${top_mem name 5}${goto 170}${top_mem pid 5}${goto 220}${top_mem cpu 5}${goto 285}${top_mem mem_res 5}
]])
