#> test:spawn/mark
# @context 湧き場所から出した敵
# @input
#   macro {n, dim}
# @within
#   function test:altar/mark
#   function test:spawn/summon
tag @s add spawn_tagged
$tag @s add spawn_$(dim)
$scoreboard players set @s test.spawn.point $(n)
