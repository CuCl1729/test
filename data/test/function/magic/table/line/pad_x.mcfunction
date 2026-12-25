#> test:magic/table/line/pad_x
# #mt_x ドット(1〜64)の空白を magic_table.line に足す。0以下なら何もしない
# @within function test:magic/table/line/row_stage

execute if score #mt_x test.temporary matches ..0 run return 0
execute store result storage test: magic_table.pn.n int 1 run scoreboard players get #mt_x test.temporary
function test:magic/table/line/pad with storage test: magic_table.pn
