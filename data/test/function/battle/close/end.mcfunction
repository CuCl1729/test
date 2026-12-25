#> test:battle/close/end
# @within
#   function test:battle/action/flee
#   function test:battle/close/end_defeat
#   function test:battle/close/end_victory

scoreboard players operation #battle_end test.battle.id = @s test.battle.id
scoreboard players operation #battle_end test.battle.arena = @s test.battle.arena

# 戦闘中のバフ・デバフは、参加者がまだこの戦闘に居るうちに外す。外したときの効果(終了時のダメージ)で
# 倒れた敵の報酬も、ここでこの戦闘の参加者へ渡す(戻した後だと戦闘の番号が消えていて、誰にも渡らない)
execute as @e[tag=battle_member,distance=..64] if score @s test.battle.id = #battle_end test.battle.id run function test:buff/clear {reason:"battle_end"}
execute as @e[tag=battle_member,tag=battle_reward_pending,distance=..64] if score @s test.battle.id = #battle_end test.battle.id at @s run function test:battle/reward/flush

# 生存者を元の座標へ戻す
execute as @e[tag=battle_member,distance=..64] if score @s test.battle.id = #battle_end test.battle.id unless score @s test.status.alive matches 0 run function test:battle/close/return_member
execute as @e[tag=battle_member,distance=..64] if score @s test.battle.id = #battle_end test.battle.id if score @s test.status.alive matches 0 run function test:battle/close/return_member_defeated

# エリアを解放
execute if score #battle_end test.battle.arena matches 1 run scoreboard players set #arena_1 test.arena.occupied 0
execute if score #battle_end test.battle.arena matches 2 run scoreboard players set #arena_2 test.arena.occupied 0
execute if score #battle_end test.battle.arena matches 3 run scoreboard players set #arena_3 test.arena.occupied 0
execute if score #battle_end test.battle.arena matches 4 run scoreboard players set #arena_4 test.arena.occupied 0

# マーカーを掃除(エリア側)
kill @e[tag=battle_marker,distance=..64]
# マーカーを掃除(入り口側。ターン制マップに残っている)
execute in test:turn as @e[tag=battle_entrance] if score @s test.battle.id = #battle_end test.battle.id run kill @s

