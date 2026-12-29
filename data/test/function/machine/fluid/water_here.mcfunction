#> test:machine/fluid/water_here
# 実行位置 = 搬入口
# @context 機械のマーカー
# @within function test:machine/port/each_at

execute if block ~1 ~ ~ minecraft:water[level=0] store result entity @s data.machine.tank.water int 1 run return run scoreboard players get #tank_max test.temporary
execute if block ~-1 ~ ~ minecraft:water[level=0] store result entity @s data.machine.tank.water int 1 run return run scoreboard players get #tank_max test.temporary
execute if block ~ ~1 ~ minecraft:water[level=0] store result entity @s data.machine.tank.water int 1 run return run scoreboard players get #tank_max test.temporary
execute if block ~ ~-1 ~ minecraft:water[level=0] store result entity @s data.machine.tank.water int 1 run return run scoreboard players get #tank_max test.temporary
execute if block ~ ~ ~1 minecraft:water[level=0] store result entity @s data.machine.tank.water int 1 run return run scoreboard players get #tank_max test.temporary
execute if block ~ ~ ~-1 minecraft:water[level=0] store result entity @s data.machine.tank.water int 1 run return run scoreboard players get #tank_max test.temporary
