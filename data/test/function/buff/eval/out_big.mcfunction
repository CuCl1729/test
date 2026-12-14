#> test:buff/eval/out_big
# 自動生成: tools/bignum/gen-eval.cjs。直接編集しない(生成元を直して再生成する)
# 大きさ a2..a8 を hi/lo に組み、符号を乗せて {ok,hi,lo} を書く。範囲外なら境界の値(飽和値)を ok:0b と一緒に書く
# @within function test:buff/eval/finish
execute if score #be_gt test.buff.work matches 1 run scoreboard players operation #be_a2 test.buff.work = #be_c0 test.buff.work
execute if score #be_gt test.buff.work matches 1 run scoreboard players operation #be_a3 test.buff.work = #be_c1 test.buff.work
execute if score #be_gt test.buff.work matches 1 run scoreboard players operation #be_a4 test.buff.work = #be_c2 test.buff.work
execute if score #be_gt test.buff.work matches 1 run scoreboard players operation #be_a5 test.buff.work = #be_c3 test.buff.work
execute if score #be_gt test.buff.work matches 1 run scoreboard players operation #be_a6 test.buff.work = #be_c4 test.buff.work
execute if score #be_gt test.buff.work matches 1 run scoreboard players operation #be_a7 test.buff.work = #be_c5 test.buff.work
execute if score #be_gt test.buff.work matches 1 run scoreboard players operation #be_a8 test.buff.work = #be_c6 test.buff.work
scoreboard players operation #be_lo test.buff.work = #be_a3 test.buff.work
scoreboard players operation #be_lo test.buff.work *= #be_100 test.buff.work
scoreboard players operation #be_lo test.buff.work += #be_a2 test.buff.work
scoreboard players operation #be_hi test.buff.work = #be_a8 test.buff.work
scoreboard players operation #be_hi test.buff.work *= #be_100 test.buff.work
scoreboard players operation #be_hi test.buff.work += #be_a7 test.buff.work
scoreboard players operation #be_hi test.buff.work *= #be_100 test.buff.work
scoreboard players operation #be_hi test.buff.work += #be_a6 test.buff.work
scoreboard players operation #be_hi test.buff.work *= #be_100 test.buff.work
scoreboard players operation #be_hi test.buff.work += #be_a5 test.buff.work
scoreboard players operation #be_hi test.buff.work *= #be_100 test.buff.work
scoreboard players operation #be_hi test.buff.work += #be_a4 test.buff.work
# -(hi|lo) は lo が0なら -hi|0、そうでなければ (-hi-1)|(10000-lo)(lo はいつも 0〜9999)
execute if score #be_sgn test.buff.work matches ..0 run scoreboard players operation #be_hi test.buff.work *= #be_neg1 test.buff.work
execute if score #be_sgn test.buff.work matches ..0 unless score #be_lo test.buff.work matches 0 run scoreboard players remove #be_hi test.buff.work 1
execute if score #be_sgn test.buff.work matches ..0 unless score #be_lo test.buff.work matches 0 run scoreboard players operation #be_lo test.buff.work *= #be_neg1 test.buff.work
execute if score #be_sgn test.buff.work matches ..0 unless score #be_lo test.buff.work matches 0 run scoreboard players add #be_lo test.buff.work 10000
data remove storage test: buff_eval.work
data modify storage test: buff_eval.result set value {ok:1b}
execute if score #be_gt test.buff.work matches 1 run data modify storage test: buff_eval.result set value {ok:0b,error:"out_of_range"}
execute store result storage test: buff_eval.result.hi int 1 run scoreboard players get #be_hi test.buff.work
execute store result storage test: buff_eval.result.lo int 1 run scoreboard players get #be_lo test.buff.work
