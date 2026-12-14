#> test:big/mul_int
# 32bitの整数どうしの積 #big_x × #big_y(test.temporary)を正確に大きな数にして #a に入れる。範囲を超えたら上限か下限で止める。
# compute の mul は答えが32bitに収まらないと失敗するので、#big_x×10000 を {hi:#big_x,lo:0} として式の核へ渡し、
# #big_y を係数(÷10000)にして掛ける。核は範囲外でも止めた値を hi / lo に書く
# @within
#   function test:job/recalc_bonus_growth_big
#   function test:status/level_bonus_big
data modify storage test: buff_eval.arg set value {terms:[{stat:"x",percent:0}],flat:0,refs:{x:{hi:0,lo:0}},big:1b}
execute store result storage test: buff_eval.arg.refs.x.hi int 1 run scoreboard players get #big_x test.temporary
execute store result storage test: buff_eval.arg.terms[0].percent int 1 run scoreboard players get #big_y test.temporary
function test:buff/eval/signed
execute store result score #a test.big.hi run data get storage test: buff_eval.result.hi
execute store result score #a test.big.lo run data get storage test: buff_eval.result.lo
