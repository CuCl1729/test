#> test:battle/action/weapon_skill/list_number
# battle_ws.out の先頭から、同じ形が2つ以上ある技の名前に番号を付けて battle_ws.num に積み直す(範囲攻撃1・範囲攻撃2)
# @within
#   function test:battle/action/weapon_skill/list
#   function test:battle/action/weapon_skill/list_number
execute unless data storage test: battle_ws.out[0] run return 0
data modify storage test: battle_ws.one set from storage test: battle_ws.out[0]
data remove storage test: battle_ws.out[0]
function test:battle/action/weapon_skill/list_number_one with storage test: battle_ws.one
data modify storage test: battle_ws.num append from storage test: battle_ws.one
function test:battle/action/weapon_skill/list_number
