#> test:battle/enemy_ai/part/target_all
# @context 手番の敵
# @input
#   macro {fn}
#       test:battle/enemy_ai/part/<fn> を、同じ戦闘(#target_battle)で生きているプレイヤー全員として実行する
# @within
#   function test:battle/enemy_ai/gimmick/curse
#   function test:battle/enemy_ai/part/strike

$execute as @a[tag=battle_member,distance=..64,scores={test.status.alive=1}] if score @s test.battle.id = #target_battle test.battle.id run function test:battle/enemy_ai/part/$(fn)
