#> test:ui/hud/each
# hud_work.list の宣言を先頭から1つずつ調べる
# @within
#   function test:ui/hud/
#   function test:ui/hud/each
execute unless data storage test: hud_work.list[0] run return 0
function test:ui/hud/check with storage test: hud_work.list[0]
data remove storage test: hud_work.list[0]
function test:ui/hud/each
