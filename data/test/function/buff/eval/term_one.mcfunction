#> test:buff/eval/term_one
# 自動生成: tools/bignum/gen-eval.cjs。直接編集しない(生成元を直して再生成する)
# data getの失敗は本物の0と区別できないため、refsの存在を先に見る。無ければ#be_errを立てて抜ける
# @input
#   macro {stat, percent}
# @within function test:buff/eval/term_loop
$execute unless data storage test: buff_eval.work.refs.$(stat) run scoreboard players set #be_err test.buff.work 1
$execute unless data storage test: buff_eval.work.refs.$(stat) run return 0

# 積が0の項は加算器に何も足さないので省く。missing_referenceを落とさないため、この短絡は上の存在チェックより後ろに置く
$scoreboard players set #be_t test.buff.work $(percent)
execute if score #be_t test.buff.work matches 0 run return 0

$execute store result score #be_v test.buff.work run data get storage test: buff_eval.work.refs.$(stat)
$execute if data storage test: buff_eval.work.refs.$(stat).hi run return run function test:buff/eval/term_big with storage test: buff_eval.work.t
execute if score #be_v test.buff.work matches 0 run return 0

# int の ref は100進の5桁 r0..r4(符号付き)。r5・r6 は {hi,lo} のときだけ使う
function test:buff/eval/split
execute if score #be_s test.buff.work matches -1 run scoreboard players operation #be_d0 test.buff.work *= #be_s test.buff.work
execute if score #be_s test.buff.work matches -1 run scoreboard players operation #be_d1 test.buff.work *= #be_s test.buff.work
execute if score #be_s test.buff.work matches -1 run scoreboard players operation #be_d2 test.buff.work *= #be_s test.buff.work
execute if score #be_s test.buff.work matches -1 run scoreboard players operation #be_d3 test.buff.work *= #be_s test.buff.work
execute if score #be_s test.buff.work matches -1 run scoreboard players operation #be_d4 test.buff.work *= #be_s test.buff.work
scoreboard players operation #be_r0 test.buff.work = #be_d0 test.buff.work
scoreboard players operation #be_r1 test.buff.work = #be_d1 test.buff.work
scoreboard players operation #be_r2 test.buff.work = #be_d2 test.buff.work
scoreboard players operation #be_r3 test.buff.work = #be_d3 test.buff.work
scoreboard players operation #be_r4 test.buff.work = #be_d4 test.buff.work
scoreboard players set #be_r5 test.buff.work 0
scoreboard players set #be_r6 test.buff.work 0
function test:buff/eval/term_mul with storage test: buff_eval.work.t
