#> test:buff/eval/cap
# 自動生成: tools/bignum/gen-eval.cjs。直接編集しない(生成元を直して再生成する)
# 大きさをmaxの桁と比べて上回っていればmaxに置き換える(符号はこの後で乗せる。maxは非負)
# @within function test:buff/eval/finish
scoreboard players operation #be_v test.buff.work = #be_max test.buff.work
scoreboard players operation #be_l test.buff.work = #be_max_l test.buff.work
scoreboard players operation #be_vb test.buff.work = #be_max_big test.buff.work
function test:buff/eval/digits
scoreboard players operation #be_c0 test.buff.work = #be_g0 test.buff.work
scoreboard players operation #be_c1 test.buff.work = #be_g1 test.buff.work
scoreboard players operation #be_c2 test.buff.work = #be_g2 test.buff.work
scoreboard players operation #be_c3 test.buff.work = #be_g3 test.buff.work
scoreboard players operation #be_c4 test.buff.work = #be_g4 test.buff.work
scoreboard players operation #be_c5 test.buff.work = #be_g5 test.buff.work
scoreboard players operation #be_c6 test.buff.work = #be_g6 test.buff.work
function test:buff/eval/cmp_bound
execute if score #be_gt test.buff.work matches 0 run return 0
scoreboard players operation #be_a2 test.buff.work = #be_c0 test.buff.work
scoreboard players operation #be_a3 test.buff.work = #be_c1 test.buff.work
scoreboard players operation #be_a4 test.buff.work = #be_c2 test.buff.work
scoreboard players operation #be_a5 test.buff.work = #be_c3 test.buff.work
scoreboard players operation #be_a6 test.buff.work = #be_c4 test.buff.work
scoreboard players operation #be_a7 test.buff.work = #be_c5 test.buff.work
scoreboard players operation #be_a8 test.buff.work = #be_c6 test.buff.work
scoreboard players set #be_a9 test.buff.work 0
scoreboard players set #be_a10 test.buff.work 0
scoreboard players set #be_a11 test.buff.work 0
scoreboard players set #be_a12 test.buff.work 0
