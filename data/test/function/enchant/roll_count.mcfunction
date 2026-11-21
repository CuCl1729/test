#> test:enchant/roll_count
# @macro count_max: 付く数の重みの合計
$execute store result score #en_r test.temporary run function test:rng/roll {key:"enchant_count",min:1,max:$(count_max)}
