local dir = debug.getinfo(1, "S").source:match("^@(.*/)") or "./"
local theme = dofile(dir .. "../theme.lua")

conky.config = theme.config({
    minimum_width = 350,
    minimum_height = 5,
    maximum_width = 350,
    gap_x = 80,
    gap_y = 10,
})

conky.text = theme.text([[
${color0}${goto 10}${font @clock}${time %I} ${color1}${time %M}${color0}${goto 10}${font @body}
Kernel: ${color1}$kernel${color0}${goto 10}
${if_match "$kernel" != "${execi 60 pacman -Q linux | cut -d' ' -f2 | sed 's/\.arch/-arch/'}"}
${color2}Reboot required:${color1} linux ${execi 60 pacman -Q linux | cut -d' ' -f2 | sed 's/\.arch/-arch/'} is installed${color0}${goto 10}
$endif
Date: ${color1}${time %A  %d %b %Y}${color0}${goto 10}
Uptime: ${color1}$uptime${color0}${goto 10}
Hostname: ${color1}$nodename ${color0}${goto 10}
Updates available: ${color1}${texeci 3600 checkupdates | wc -l}${color0}${goto 10}
Load: ${color1}$loadavg
]])
