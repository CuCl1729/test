#> test:enchant/roll_one
# @macro pmax: 重みの合計。1..pmax の目で、累計(upto)がその目以上になる最初の行を選ぶ
$execute store result score #en_r test.temporary run function test:rng/roll {key:"enchant_pick",min:1,max:$(pmax)}
data modify storage test: ench_work.pool set from storage test: ench_work.pool_all
data remove storage test: ench_work.pick
function test:enchant/roll_walk
execute if data storage test: ench_work.pick.id run function test:enchant/roll_add with storage test: ench_work.pick
