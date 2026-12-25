#> test:battle/action/weapon_skill/resolve
# 投射の武器の技の相手が決まったとき(test:battle/ui/target/minecart_resolve / test:battle/ui/target/confirm の pending_target_action 4)
# @context 手番のプレイヤー
# @within
#   function test:battle/action/weapon_skill/cast
#   function test:battle/ui/target/confirm
#   function test:battle/ui/target/minecart_resolve
execute unless function test:battle/ui/current_actor run return 0
execute unless score @s test.battle.pending_target_action matches 4 run return 0
scoreboard players set @s test.battle.pending_target_action 0
execute unless data entity @n[tag=battle_marker,distance=..64] data.turn.pending_weapon run return 0
function test:battle/action/weapon_skill/fire with entity @n[tag=battle_marker,distance=..64] data.turn.pending_weapon
