#> test:big/text_group
# 内部。text で、3桁の組 #big_n を big.fmt.<k> に入れる。
# #big_lead は 0 = まだ何も出していない、1 = 上の組がある(カンマと0埋め)、2 = 先頭として出す
# @input
#   macro {k}
#       入れる先(g3〜g0)
# @within function test:big/text_body
execute if score #big_lead test.temporary matches 0 if score #big_n test.temporary matches 0 run return 0
execute store result storage test: big.piece.n int 1 run scoreboard players get #big_n test.temporary
data modify storage test: big.piece.pre set value ""
execute if score #big_lead test.temporary matches 1 run data modify storage test: big.piece.pre set value ","
execute if score #big_lead test.temporary matches 1 if score #big_n test.temporary matches ..99 run data modify storage test: big.piece.pre set value ",0"
execute if score #big_lead test.temporary matches 1 if score #big_n test.temporary matches ..9 run data modify storage test: big.piece.pre set value ",00"
scoreboard players set #big_lead test.temporary 1
$data modify storage test: big.piece.k set value "$(k)"
function test:big/text_set with storage test: big.piece
