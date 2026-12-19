#> test:ui/hud/join_each
# hud_work.list の先頭の宣言の部品を test.hud.line に足す
# @within
#   function test:ui/hud/join
#   function test:ui/hud/join_each
execute unless data storage test: hud_work.list[0] run return 0
function test:ui/hud/join_one with storage test: hud_work.list[0]
data remove storage test: hud_work.list[0]
function test:ui/hud/join_each
