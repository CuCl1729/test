#> test:big/text_frac
# 内部。text で、小数部 #big_f(0〜99)を big.fmt.f に入れる。0 なら何も出さず、末尾の0は省く
# @within function test:big/text_body
execute if score #big_frac_on test.temporary matches 0 run return 0
execute if score #big_f test.temporary matches 0 run return 0
data modify storage test: big.piece.k set value "f"
data modify storage test: big.piece.pre set value "."
execute if score #big_f test.temporary matches 1..9 run data modify storage test: big.piece.pre set value ".0"
scoreboard players operation #big_n test.temporary = #big_f test.temporary
scoreboard players operation #big_n test.temporary %= #10 test.constant
execute if score #big_n test.temporary matches 0 run scoreboard players operation #big_f test.temporary /= #10 test.constant
execute store result storage test: big.piece.n int 1 run scoreboard players get #big_f test.temporary
function test:big/text_set with storage test: big.piece
