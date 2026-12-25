#> test:smith/modify/regrow_loop
# #sm_total 回、0..smith.rr.max の目でサブステを1つ選び、その grow を1増やす
# @within
#   function test:smith/modify/regrow
#   function test:smith/modify/regrow_loop
execute if score #sm_total test.temporary matches ..0 run return 0
function test:smith/modify/regrow_pick with storage test: smith.rr
function test:smith/modify/regrow_add with storage test: smith.rr
scoreboard players remove #sm_total test.temporary 1
function test:smith/modify/regrow_loop
