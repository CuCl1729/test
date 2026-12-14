#> test:buff/eval/term_big
# 自動生成: tools/bignum/gen-eval.cjs。直接編集しない(生成元を直して再生成する)
# {hi,lo} の ref を100進の7桁 r0..r6 にする。lo は 0〜9999 で符号を持たないので2桁そのまま、hi は符号付きで r2..r6
# @input
#   macro {stat}
# @within function test:buff/eval/term_one
$execute store result score #be_v test.buff.work run data get storage test: buff_eval.work.refs.$(stat).hi
$execute store result score #be_l test.buff.work run data get storage test: buff_eval.work.refs.$(stat).lo
execute if score #be_v test.buff.work matches 0 if score #be_l test.buff.work matches 0 run return 0

scoreboard players operation #be_r0 test.buff.work = #be_l test.buff.work
scoreboard players operation #be_r0 test.buff.work %= #be_100 test.buff.work
scoreboard players operation #be_r1 test.buff.work = #be_l test.buff.work
scoreboard players operation #be_r1 test.buff.work /= #be_100 test.buff.work
function test:buff/eval/split
execute if score #be_s test.buff.work matches -1 run scoreboard players operation #be_d0 test.buff.work *= #be_s test.buff.work
execute if score #be_s test.buff.work matches -1 run scoreboard players operation #be_d1 test.buff.work *= #be_s test.buff.work
execute if score #be_s test.buff.work matches -1 run scoreboard players operation #be_d2 test.buff.work *= #be_s test.buff.work
execute if score #be_s test.buff.work matches -1 run scoreboard players operation #be_d3 test.buff.work *= #be_s test.buff.work
execute if score #be_s test.buff.work matches -1 run scoreboard players operation #be_d4 test.buff.work *= #be_s test.buff.work
scoreboard players operation #be_r2 test.buff.work = #be_d0 test.buff.work
scoreboard players operation #be_r3 test.buff.work = #be_d1 test.buff.work
scoreboard players operation #be_r4 test.buff.work = #be_d2 test.buff.work
scoreboard players operation #be_r5 test.buff.work = #be_d3 test.buff.work
scoreboard players operation #be_r6 test.buff.work = #be_d4 test.buff.work
function test:buff/eval/term_mul with storage test: buff_eval.work.t
