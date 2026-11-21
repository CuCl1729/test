#> test:enchant/roll_count
# @input
#   macro {count_max}
#       付く数の重みの合計
# @within function test:enchant/roll
$execute store result score #en_r test.temporary run function test:rng/roll {key:"enchant_count",min:1,max:$(count_max)}
