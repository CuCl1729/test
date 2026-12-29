#> test:aspect/break/gain
# @context 押したプレイヤー
# @input
#   macro {id, label, color}
#       相
# @within function test:aspect/break/gain_loop

$execute unless score #asp_gain test.aspect.$(id) matches 1.. run return 0
$scoreboard players operation @s test.aspect.$(id) += #asp_gain test.aspect.$(id)
$execute store result storage test: aspect_work.g.n int 1 run scoreboard players get #asp_gain test.aspect.$(id)
function test:aspect/break/text with storage test: aspect_work.g
