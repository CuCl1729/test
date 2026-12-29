#> test:aspect/need/add
# @input
#   macro {id, n}
#       相と量
# @within function test:aspect/need/add_loop

$scoreboard players add #asp_need test.aspect.$(id) $(n)
