#> test:aspect/add
# @context 相を得るプレイヤー
# @input
#   macro {id, n}
#       相と量
# @within
#   function test:aspect/add_loop
#   function test:debug/aspect_add/loop

$scoreboard players add @s test.aspect.$(id) $(n)
