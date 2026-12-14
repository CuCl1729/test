#> test:buff/eval/out_int
# 自動生成: tools/bignum/gen-eval.cjs。直接編集しない(生成元を直して再生成する)
# 大きさ a2..a6 を int に組んで {ok,value} を書く。負の値から先に組み立てるとINT_MINまで桁あふれなく表現できる
# @within function test:buff/eval/finish
scoreboard players set #be_out test.buff.work 0
scoreboard players operation #be_out test.buff.work *= #be_100 test.buff.work
scoreboard players operation #be_out test.buff.work -= #be_a6 test.buff.work
scoreboard players operation #be_out test.buff.work *= #be_100 test.buff.work
scoreboard players operation #be_out test.buff.work -= #be_a5 test.buff.work
scoreboard players operation #be_out test.buff.work *= #be_100 test.buff.work
scoreboard players operation #be_out test.buff.work -= #be_a4 test.buff.work
scoreboard players operation #be_out test.buff.work *= #be_100 test.buff.work
scoreboard players operation #be_out test.buff.work -= #be_a3 test.buff.work
scoreboard players operation #be_out test.buff.work *= #be_100 test.buff.work
scoreboard players operation #be_out test.buff.work -= #be_a2 test.buff.work
execute if score #be_sgn test.buff.work matches 1.. run scoreboard players operation #be_out test.buff.work *= #be_neg1 test.buff.work
data remove storage test: buff_eval.work
data modify storage test: buff_eval.result set value {ok:1b}
execute store result storage test: buff_eval.result.value int 1 run scoreboard players get #be_out test.buff.work
