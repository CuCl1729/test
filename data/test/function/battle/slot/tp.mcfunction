#> test:battle/slot/tp
# 自分の番号の立ち位置へ転送する。床(14×14、原点はアリーナの x,100,z)の上で、
# プレイヤーは z+4 の列に2マスおき6人ずつ(後ろの列は z+2)、敵は z+10 の列に3マスおき4体ずつ(後ろは z+12)、
# 中央から左右に並べて向かい合わせる
# @context 参加者(test.battle.arena と test.battle.slot は設定済み)
# @within
#   function test:battle/edge/check
#   function test:battle/edge/reach
#   function test:battle/open/enter_arena
#   function test:battle/rejoin

scoreboard players operation #slot_x0 test.temporary = @s test.battle.arena
scoreboard players remove #slot_x0 test.temporary 1
scoreboard players operation #slot_x0 test.temporary *= #500 test.constant
scoreboard players operation #slot_c test.temporary = @s test.battle.slot
scoreboard players operation #slot_r test.temporary = @s test.battle.slot

execute if entity @s[type=player] run function test:battle/slot/xz_player
execute if entity @s[type=!player] run function test:battle/slot/xz_enemy

execute store result storage test: battle_slot.x int 1 run scoreboard players get #slot_x0 test.temporary
execute store result storage test: battle_slot.z int 1 run scoreboard players get #slot_z test.temporary
function test:battle/slot/tp_at with storage test: battle_slot
