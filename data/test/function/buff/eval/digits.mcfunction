#> test:buff/eval/digits
# 自動生成: tools/bignum/gen-eval.cjs。直接編集しない(生成元を直して再生成する)
# 値を符号付きの100進7桁 #be_g0..g6 にする。#be_vb が 0 なら int の #be_v、1 なら hi=#be_v lo=#be_l
# @within
#   function test:buff/eval/cap
#   function test:buff/eval/finish
function test:buff/eval/split
execute if score #be_s test.buff.work matches -1 run scoreboard players operation #be_d0 test.buff.work *= #be_s test.buff.work
execute if score #be_s test.buff.work matches -1 run scoreboard players operation #be_d1 test.buff.work *= #be_s test.buff.work
execute if score #be_s test.buff.work matches -1 run scoreboard players operation #be_d2 test.buff.work *= #be_s test.buff.work
execute if score #be_s test.buff.work matches -1 run scoreboard players operation #be_d3 test.buff.work *= #be_s test.buff.work
execute if score #be_s test.buff.work matches -1 run scoreboard players operation #be_d4 test.buff.work *= #be_s test.buff.work
execute if score #be_vb test.buff.work matches 0 run scoreboard players operation #be_g0 test.buff.work = #be_d0 test.buff.work
execute if score #be_vb test.buff.work matches 0 run scoreboard players operation #be_g1 test.buff.work = #be_d1 test.buff.work
execute if score #be_vb test.buff.work matches 0 run scoreboard players operation #be_g2 test.buff.work = #be_d2 test.buff.work
execute if score #be_vb test.buff.work matches 0 run scoreboard players operation #be_g3 test.buff.work = #be_d3 test.buff.work
execute if score #be_vb test.buff.work matches 0 run scoreboard players operation #be_g4 test.buff.work = #be_d4 test.buff.work
execute if score #be_vb test.buff.work matches 0 run scoreboard players set #be_g5 test.buff.work 0
execute if score #be_vb test.buff.work matches 0 run scoreboard players set #be_g6 test.buff.work 0
execute if score #be_vb test.buff.work matches 0 run return 0
scoreboard players operation #be_g0 test.buff.work = #be_l test.buff.work
scoreboard players operation #be_g0 test.buff.work %= #be_100 test.buff.work
scoreboard players operation #be_g1 test.buff.work = #be_l test.buff.work
scoreboard players operation #be_g1 test.buff.work /= #be_100 test.buff.work
scoreboard players operation #be_g2 test.buff.work = #be_d0 test.buff.work
scoreboard players operation #be_g3 test.buff.work = #be_d1 test.buff.work
scoreboard players operation #be_g4 test.buff.work = #be_d2 test.buff.work
scoreboard players operation #be_g5 test.buff.work = #be_d3 test.buff.work
scoreboard players operation #be_g6 test.buff.work = #be_d4 test.buff.work
