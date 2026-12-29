#> test:aspect/need/check/one
# @context 払うプレイヤー
# @input
#   macro {id}
#       相
# @within function test:aspect/need/check/loop

$execute unless score #asp_need test.aspect.$(id) matches 1.. run return 0
$scoreboard players operation #asp_have test.temporary = @s test.aspect.$(id)
$execute store result storage test: aspect_work.c.n int 1 run scoreboard players get #asp_need test.aspect.$(id)
execute store result storage test: aspect_work.c.have int 1 run scoreboard players get #asp_have test.temporary
scoreboard players set #asp_lack test.temporary 0
$execute if entity @s[gamemode=!creative] if score #asp_have test.temporary < #asp_need test.aspect.$(id) run scoreboard players set #asp_lack test.temporary 1
function test:aspect/need/check/line with storage test: aspect_work.c
