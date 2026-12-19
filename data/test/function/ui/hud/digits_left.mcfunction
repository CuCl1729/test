#> test:ui/hud/digits_left
# hud_work.s の文字を前から1つずつ、枠 hud_work.slots(左から)に入れて hud_work.part に足す。枠が尽きたら残りは出さない
# @within
#   function test:ui/hud/digits_left
#   function test:ui/hud/render_gauge
#   function test:ui/hud/render_number
execute if data storage test: hud_work{s:""} run return 0
execute unless data storage test: hud_work.slots[0] run return 0
data modify storage test: hud_work.c.c set string storage test: hud_work.s 0 1
data modify storage test: hud_work.s set string storage test: hud_work.s 1
data modify storage test: hud_work.part append from storage test: hud_work.slots[0]
data remove storage test: hud_work.slots[0]
function test:ui/hud/char with storage test: hud_work.c
function test:ui/hud/digits_left
