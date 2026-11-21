#> test:status/regene/mp
# @within
#   function test:battle/turn_start_player
#   function test:status/regene/
scoreboard players operation @s test.status.mp += @s test.status.mp_regene

execute if score @s test.status.mp > @s test.status.mp_max run scoreboard players operation @s test.status.mp = @s test.status.mp_max
