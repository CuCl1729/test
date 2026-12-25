#> test:battle/close/return_member_defeated
# @context 戦闘終了時点で死亡している参加者
# @within
#   function test:battle/close/end
#   function test:battle/rejoin

# 戦闘中のバフ・デバフと、防具の自動発動の残った予約を消す(test:battle/close/return_member と同じ)
function test:buff/clear {reason:"battle_end"}
execute if entity @s[type=player] run function test:equip/proc/clear_queue
execute if entity @s[type=player] run function test:job/skill/cd/battle_end

scoreboard players operation @s test.status.hp.hi = @s test.status.hp_max.hi
scoreboard players operation @s test.status.hp.lo = @s test.status.hp_max.lo
function test:status/hp/sync
scoreboard players set @s test.battle.id 0
# 手番の順番も消す(残っていると、右クリックで戦闘の行動判定が動いてしまう)
scoreboard players set @s test.battle.turn_order 0
tag @s remove battle_member

execute store result storage test: battle.temporary.x int 1 run scoreboard players get @s test.battle.return_x
execute store result storage test: battle.temporary.y int 1 run scoreboard players get @s test.battle.return_y
execute store result storage test: battle.temporary.z int 1 run scoreboard players get @s test.battle.return_z

execute in test:turn run function test:battle/close/goto_safe_area with storage test: battle.temporary