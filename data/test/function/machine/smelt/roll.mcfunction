#> test:machine/smelt/roll
# 1..合計を引いて #main_roll に入れる(rng のキー refine_main)
# @input
#   macro {max}
#       重みの合計
# @within function test:machine/smelt/finish

$execute store result score #main_roll test.temporary run function test:rng/roll {key:"refine_main",min:1,max:$(max)}
