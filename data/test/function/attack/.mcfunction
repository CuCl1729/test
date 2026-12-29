#> test:attack/
# @within function test:trigger/left_click/
function test:attack/prepare

execute anchored eyes positioned ^ ^ ^0.5 run function test:scan/ray_cast/
execute if data storage test: attack.player.test.shot unless score @s test.battle.id matches 1.. at @s run function test:attack/shot
