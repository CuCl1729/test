#> test:buff/eval/bound_int
# 自動生成: tools/bignum/gen-eval.cjs。直接編集しない(生成元を直して再生成する)
# 2147483647 の桁。負なら 2147483648(int32に収まらないので c0 だけ差し替える)
# @within function test:buff/eval/finish
scoreboard players set #be_c0 test.buff.work 47
scoreboard players set #be_c1 test.buff.work 36
scoreboard players set #be_c2 test.buff.work 48
scoreboard players set #be_c3 test.buff.work 47
scoreboard players set #be_c4 test.buff.work 21
scoreboard players set #be_c5 test.buff.work 0
scoreboard players set #be_c6 test.buff.work 0
execute if score #be_sgn test.buff.work matches ..-1 run scoreboard players set #be_c0 test.buff.work 48
