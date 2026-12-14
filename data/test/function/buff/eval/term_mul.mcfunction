#> test:buff/eval/term_mul
# 自動生成: tools/bignum/gen-eval.cjs。直接編集しない(生成元を直して再生成する)
# percent(32bit)を桁に分け、0でない桁だけ r0..r6 と掛けて加算器へ足す(percent 10000 は1桁だけ)
# @input
#   macro {percent}
# @within
#   function test:buff/eval/term_big
#   function test:buff/eval/term_one
$scoreboard players set #be_v test.buff.work $(percent)
function test:buff/eval/split
execute if score #be_s test.buff.work matches -1 run scoreboard players operation #be_d0 test.buff.work *= #be_s test.buff.work
execute if score #be_s test.buff.work matches -1 run scoreboard players operation #be_d1 test.buff.work *= #be_s test.buff.work
execute if score #be_s test.buff.work matches -1 run scoreboard players operation #be_d2 test.buff.work *= #be_s test.buff.work
execute if score #be_s test.buff.work matches -1 run scoreboard players operation #be_d3 test.buff.work *= #be_s test.buff.work
execute if score #be_s test.buff.work matches -1 run scoreboard players operation #be_d4 test.buff.work *= #be_s test.buff.work
execute unless score #be_d0 test.buff.work matches 0 run function test:buff/eval/mul0
execute unless score #be_d1 test.buff.work matches 0 run function test:buff/eval/mul1
execute unless score #be_d2 test.buff.work matches 0 run function test:buff/eval/mul2
execute unless score #be_d3 test.buff.work matches 0 run function test:buff/eval/mul3
execute unless score #be_d4 test.buff.work matches 0 run function test:buff/eval/mul4
