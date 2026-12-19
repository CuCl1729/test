#> test:battle/action/flee_mark
# 逃げた人の戻り先に一番近い戻り先を持つ敵なら、その戻り先を storage test: flee_work.e {x, y, z} に入れる
# (#fl_px / #fl_pz = 逃げた人の戻り先、#fl_best = それまでで一番近い距離の2乗)
# @context 逃げた人と同じ戦闘の敵(アリーナで、戦闘が終わる前)
# @within function test:battle/action/flee

scoreboard players operation #fl_dx test.temporary = @s test.battle.return_x
scoreboard players operation #fl_dx test.temporary -= #fl_px test.temporary
scoreboard players operation #fl_dx test.temporary *= #fl_dx test.temporary
scoreboard players operation #fl_dz test.temporary = @s test.battle.return_z
scoreboard players operation #fl_dz test.temporary -= #fl_pz test.temporary
scoreboard players operation #fl_dz test.temporary *= #fl_dz test.temporary
scoreboard players operation #fl_dx test.temporary += #fl_dz test.temporary
execute if score #fl_dx test.temporary >= #fl_best test.temporary run return 0
scoreboard players operation #fl_best test.temporary = #fl_dx test.temporary
execute store result storage test: flee_work.e.x int 1 run scoreboard players get @s test.battle.return_x
execute store result storage test: flee_work.e.y int 1 run scoreboard players get @s test.battle.return_y
execute store result storage test: flee_work.e.z int 1 run scoreboard players get @s test.battle.return_z
