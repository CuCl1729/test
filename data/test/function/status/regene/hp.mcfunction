#> test:status/regene/hp
# @within
#   function test:battle/turn_start_player
#   function test:magic/effect/heal
#   function test:status/regene/
scoreboard players operation @s test.status.hp += @s test.status.hp_regene

execute if score @s test.status.hp > @s test.status.hp_max run scoreboard players operation @s test.status.hp = @s test.status.hp_max
function test:status/hp/sync
