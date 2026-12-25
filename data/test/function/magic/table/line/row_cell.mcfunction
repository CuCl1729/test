#> test:magic/table/line/row_cell
# 要素1つ(アイコン、2つ以上なら ×数)を magic_table.line に足し、その幅を #mt_x から引く
# @input
#   macro {n, w}
#       段の中の要素(n は数、w は幅)
# @within function test:magic/table/line/row_stage

data modify storage test: magic_table.line.extra append from storage test: magic_table.rq[0].cells[0].c
$scoreboard players set #mt_y test.temporary $(n)
$execute if score #mt_y test.temporary matches 2.. run data modify storage test: magic_table.line.extra append value {text:"×$(n)",color:"gray"}
$scoreboard players remove #mt_x test.temporary $(w)
