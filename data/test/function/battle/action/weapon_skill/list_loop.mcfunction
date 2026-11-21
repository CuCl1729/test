#> test:battle/action/weapon_skill/list_loop
# battle_ws.in の技を1件ずつ見て、戦闘で使えるものに名前(形で「範囲攻撃」「投射攻撃」「自己強化」。同じ形が2つ以上なら番号)を付けて out に積む
# @within
#   function test:battle/action/weapon_skill/list
#   function test:battle/action/weapon_skill/list_loop
execute unless data storage test: battle_ws.in[0] run return 0
data modify storage test: battle_ws.one set from storage test: battle_ws.in[0]
data remove storage test: battle_ws.in[0]
scoreboard players set #ws_ok test.temporary 1
execute if data storage test: battle_ws.one.action.recipe store result score #ws_ok test.temporary run function test:magic/recipe/battle_allowed with storage test: battle_ws.one.action
execute if score #ws_ok test.temporary matches 1 run function test:battle/action/weapon_skill/list_add
function test:battle/action/weapon_skill/list_loop
