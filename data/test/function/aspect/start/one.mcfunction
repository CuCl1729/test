#> test:aspect/start/one
# @context プレイヤー
# @input
#   macro {id}
#       相
# @within function test:aspect/start/loop

$scoreboard players set @s test.aspect.$(id) 0
$execute unless data storage test: aspect_work.q[0].mix run scoreboard players operation @s test.aspect.$(id) = #asp_start test.temporary
