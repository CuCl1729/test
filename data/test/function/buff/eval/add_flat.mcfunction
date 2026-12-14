#> test:buff/eval/add_flat
# 自動生成: tools/bignum/gen-eval.cjs。直接編集しない(生成元を直して再生成する)
# flat の桁 #be_g0..g6 を a2..a8 へ足す(flat×10000 なので2桁ずらす)
# @within function test:buff/eval/finish
scoreboard players operation #be_a2 test.buff.work += #be_g0 test.buff.work
scoreboard players operation #be_a3 test.buff.work += #be_g1 test.buff.work
scoreboard players operation #be_a4 test.buff.work += #be_g2 test.buff.work
scoreboard players operation #be_a5 test.buff.work += #be_g3 test.buff.work
scoreboard players operation #be_a6 test.buff.work += #be_g4 test.buff.work
scoreboard players operation #be_a7 test.buff.work += #be_g5 test.buff.work
scoreboard players operation #be_a8 test.buff.work += #be_g6 test.buff.work
