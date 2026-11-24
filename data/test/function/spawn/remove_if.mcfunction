#> test:spawn/remove_if
# @context プレイヤー
# @input
#   macro {id, n, enemy, x, y, z}
# @within function test:spawn/remove_here
$execute positioned $(x) $(y) $(z) unless entity @s[distance=..3] run return 0
$data remove storage test: spawn_world.point.$(id)
$data remove storage test: spawn_world.ids[{id:"$(id)"}]
$data remove storage test: spawn_world.at."$(x)_$(y)_$(z)"
$data remove storage test: spawn_state.action.$(id)
$data remove storage test: spawn_state.turn.$(id)
$execute as @e[tag=spawn_tagged,scores={test.spawn.point=$(n)}] run function test:spawn/discard
$tellraw @s [{text:"湧き場所を消した: ",color:"gray"},{text:"$(enemy)",color:"white"},{text:" ($(id))",color:"dark_gray"}]
return 1
