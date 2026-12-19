#> test:battle/ui/current_actor
# 近くのアリーナで、現在の手番を持つかを返す。
# @context 入力するプレイヤー
# @within
#   function test:battle/action/job_skill/magic/resolve
#   function test:battle/action/job_skill_cast
#   function test:battle/action/weapon_skill/cast
#   function test:battle/action/weapon_skill/resolve
#   function test:battle/edge/reach
#   function test:battle/tick
#   function test:battle/ui/cart_answer
#   function test:battle/ui/item_check

execute unless entity @s[type=player,tag=battle_member] run return 0
# 印が見つからないと下の比較は失敗し、return 0 に届かず 1 を返してしまう
execute unless entity @n[tag=battle_marker,distance=..64] run return 0
execute unless score @n[tag=battle_marker,distance=..64] test.battle.acting matches 1 run return 0
execute unless score @s test.battle.id = @n[tag=battle_marker,distance=..64] test.battle.id run return 0
execute unless score @s test.battle.turn_order = @n[tag=battle_marker,distance=..64] test.battle.current_turn run return 0
return 1
