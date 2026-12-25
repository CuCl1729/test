#> test:magic/table/line/row_stage
# magic_table.rq の先頭の段の、この行の分を足す: 先頭の要素(無ければ空き)を段の幅まで空白で埋め、
# つなぎがあれば1行目はつなぎのアイコン(前後に3空ける)、2行目から下は同じ幅の空白。段は magic_table.st に戻す
# @within
#   function test:magic/table/line/row_loop
#   function test:magic/table/line/row_stage

execute unless data storage test: magic_table.rq[0] run return 0
execute store result score #mt_x test.temporary run data get storage test: magic_table.rq[0].w
execute if data storage test: magic_table.rq[0].cells[0] run function test:magic/table/line/row_cell with storage test: magic_table.rq[0].cells[0]
data remove storage test: magic_table.rq[0].cells[0]
function test:magic/table/line/pad_x
execute if data storage test: magic_table.rq[0].link if score #mt_r test.temporary matches 0 run data modify storage test: magic_table.line.extra append from storage test: asset.magic.pad[3]
execute if data storage test: magic_table.rq[0].link if score #mt_r test.temporary matches 0 run data modify storage test: magic_table.line.extra append from storage test: magic_table.rq[0].link
execute if data storage test: magic_table.rq[0].link if score #mt_r test.temporary matches 0 run data modify storage test: magic_table.line.extra append from storage test: asset.magic.pad[3]
execute if data storage test: magic_table.rq[0].link unless score #mt_r test.temporary matches 0 store result score #mt_x test.temporary run data get storage test: magic_table.rq[0].link_w
execute if data storage test: magic_table.rq[0].link unless score #mt_r test.temporary matches 0 run function test:magic/table/line/pad_x
data modify storage test: magic_table.st append from storage test: magic_table.rq[0]
data remove storage test: magic_table.rq[0]
function test:magic/table/line/row_stage
