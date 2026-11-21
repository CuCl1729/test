#> test:battle/action/weapon_skill/list_name
# 形の名前を付け、同じ形の何番目か(nth)を数える
# (同じ形が2つ以上あれば、全部が出そろってから test:battle/action/weapon_skill/list_number が番号を付ける)
# @input
#   macro {form}
#       aoe / projectile / self
# @within function test:battle/action/weapon_skill/list_add
$execute store result score #ws_n test.temporary run data get storage test: battle_ws.n.$(form)
scoreboard players add #ws_n test.temporary 1
$execute store result storage test: battle_ws.n.$(form) int 1 run scoreboard players get #ws_n test.temporary
execute store result storage test: battle_ws.one.nth int 1 run scoreboard players get #ws_n test.temporary
data modify storage test: battle_ws.one.label set value "範囲攻撃"
execute if data storage test: battle_ws{form:"projectile"} run data modify storage test: battle_ws.one.label set value "投射攻撃"
execute if data storage test: battle_ws{form:"self"} run data modify storage test: battle_ws.one.label set value "自己強化"
