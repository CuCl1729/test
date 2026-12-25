#> test:asset/magic/buff
# バフを付ける要素(「魔法の要素」タブの バフ の列)。素材の個数(戦闘中は選択回数)ぶん、段に max_stacks まで重ねる。
# 超えた分は無視してコストも取らない
# @input
#   macro {buff, max_stacks, cost}
# @within function test:asset/magic/run
scoreboard players set #buff_stack test.temporary 0
$execute store result score #buff_stack test.temporary run data get storage test: magic.loot.status.buff[{id:"$(buff)"}].stacks
$execute if score #buff_stack test.temporary matches $(max_stacks).. run return 0
$scoreboard players add #cost test.temporary $(cost)
scoreboard players add #buff_stack test.temporary 1
$execute if score #buff_stack test.temporary matches 1 run data modify storage test: magic.loot.status.buff append value {id:"$(buff)",stacks:1}
$execute store result storage test: magic.loot.status.buff[{id:"$(buff)"}].stacks int 1 run scoreboard players get #buff_stack test.temporary
