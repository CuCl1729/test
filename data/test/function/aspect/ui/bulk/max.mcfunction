#> test:aspect/ui/bulk/max
# 混ぜられる数を #asp_max test.temporary に入れる
# @context プレイヤー
# @input
#   macro {a, b}
#       混ぜる相
# @within function test:aspect/ui/bulk

execute if entity @s[gamemode=creative] run return run scoreboard players set #asp_max test.temporary 64
$scoreboard players operation #asp_max test.temporary = @s test.aspect.$(a)
$scoreboard players operation #asp_max test.temporary < @s test.aspect.$(b)
