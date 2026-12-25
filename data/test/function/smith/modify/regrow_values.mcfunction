#> test:smith/modify/regrow_values
# 添字 #sm_i のサブステの値を「表の値 ×(1 + grow)」にする(0.01単位で計算)。最後まで繰り返す
# @within
#   function test:smith/modify/regrow
#   function test:smith/modify/regrow_values
execute store result storage test: smith.rv.i int 1 run scoreboard players get #sm_i test.temporary
data remove storage test: smith.rv.type
function test:smith/modify/regrow_type with storage test: smith.rv
execute unless data storage test: smith.rv.type run return 0
function test:smith/modify/regrow_value with storage test: smith.rv
scoreboard players add #sm_i test.temporary 1
function test:smith/modify/regrow_values
