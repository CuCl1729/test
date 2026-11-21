#> test:machine/by/roll
# 1..100 を引いて #by_roll に入れる
# @input
#   macro {key}
#       rng のキー(pre_by / refine_by)
# @within function test:machine/by/loop

$execute store result score #by_roll test.temporary run function test:rng/roll {key:"$(key)",min:1,max:100}
