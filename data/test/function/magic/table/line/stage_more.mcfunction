#> test:magic/table/line/stage_more
# 今の段にもうある要素の数を1増やし、その幅(#mt_x のアイコンの幅 + ×と数字)と段の幅 w を直す
# @context プレイヤー
# @input
#   macro {id}
#       形・修飾・効果の要素
# @within function test:magic/table/line/stage_add

$execute store result score #mt_y test.temporary run data get storage test: magic_table.st[-1].cells[{id:"$(id)"}].n
$execute store result storage test: magic_table.st[-1].cells[{id:"$(id)"}].n int 1 run scoreboard players add #mt_y test.temporary 1
scoreboard players add #mt_x test.temporary 12
execute if score #mt_y test.temporary matches 10.. run scoreboard players add #mt_x test.temporary 6
$execute store result storage test: magic_table.st[-1].cells[{id:"$(id)"}].w int 1 run scoreboard players get #mt_x test.temporary
execute store result score #mt_y test.temporary run data get storage test: magic_table.st[-1].w
execute if score #mt_x test.temporary > #mt_y test.temporary store result storage test: magic_table.st[-1].w int 1 run scoreboard players get #mt_x test.temporary
