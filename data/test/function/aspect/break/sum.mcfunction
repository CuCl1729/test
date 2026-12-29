#> test:aspect/break/sum
# @input
#   macro {id, n}
#       相と、1個から取れる量
# @within function test:aspect/break/sum_loop

$scoreboard players set #asp_n test.temporary $(n)
scoreboard players operation #asp_n test.temporary *= #asp_count test.temporary
$scoreboard players operation #asp_gain test.aspect.$(id) += #asp_n test.temporary
