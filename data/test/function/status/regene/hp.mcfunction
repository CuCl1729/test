#> test:status/regene/hp
# @within
#   function test:battle/turn_start_player
#   function test:consumable/heal
#   function test:status/regene/
execute store result score #b test.big.hi run scoreboard players get @s test.status.hp_regene.hi
execute store result score #b test.big.lo run scoreboard players get @s test.status.hp_regene.lo
function test:status/hp/heal
