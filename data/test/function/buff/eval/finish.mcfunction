#> test:buff/eval/finish
# 自動生成: tools/bignum/gen-eval.cjs。直接編集しない(生成元を直して再生成する)
# flatの加算から確定値の書き出しまで。resultはここで一度だけ書く
# @within function test:buff/eval/run

# flatは生の値のまま加えると桁あふれの恐れがあるため、桁に分けてa2..a8(除算前の列)へ足す
scoreboard players operation #be_v test.buff.work = #be_flat test.buff.work
scoreboard players operation #be_l test.buff.work = #be_flat_l test.buff.work
scoreboard players operation #be_vb test.buff.work = #be_flat_big test.buff.work
execute unless score #be_v test.buff.work matches 0 run function test:buff/eval/digits
execute if score #be_v test.buff.work matches 0 unless score #be_l test.buff.work matches 0 run function test:buff/eval/digits
execute unless score #be_v test.buff.work matches 0 run function test:buff/eval/add_flat
execute if score #be_v test.buff.work matches 0 unless score #be_l test.buff.work matches 0 run function test:buff/eval/add_flat

function test:buff/eval/propagate

# 10000で割るのは下2桁(a0,a1)を捨てるのと同じ。余りは非負なので残りはそのままfloor(.../10000)
scoreboard players set #be_a0 test.buff.work 0
scoreboard players set #be_a1 test.buff.work 0

# a12が負なら小計全体が負。参照ごとではなく小計全体を0にクランプする(個々のrefは負のままでよい)
execute if score #be_signed test.buff.work matches 0 if score #be_a12 test.buff.work matches ..-1 if score #be_big test.buff.work matches 0 run data modify storage test: buff_eval.result set value {ok:1b,value:0}
execute if score #be_signed test.buff.work matches 0 if score #be_a12 test.buff.work matches ..-1 if score #be_big test.buff.work matches 1 run data modify storage test: buff_eval.result set value {ok:1b,hi:0,lo:0}
execute if score #be_signed test.buff.work matches 0 if score #be_a12 test.buff.work matches ..-1 run data remove storage test: buff_eval.work
execute if score #be_signed test.buff.work matches 0 if score #be_a12 test.buff.work matches ..-1 run return 0

# signed: 0クランプせず、負の小計を大きさへ反転してpropagateし直し、signを-1にする。
# a12反転後は..-1判定が使えなくなるので、先にflipフラグへ結果を控える
scoreboard players set #be_flip test.buff.work 0
execute if score #be_signed test.buff.work matches 1 if score #be_a12 test.buff.work matches ..-1 run scoreboard players set #be_flip test.buff.work 1
execute if score #be_flip test.buff.work matches 1 run scoreboard players operation #be_a0 test.buff.work *= #be_neg1 test.buff.work
execute if score #be_flip test.buff.work matches 1 run scoreboard players operation #be_a1 test.buff.work *= #be_neg1 test.buff.work
execute if score #be_flip test.buff.work matches 1 run scoreboard players operation #be_a2 test.buff.work *= #be_neg1 test.buff.work
execute if score #be_flip test.buff.work matches 1 run scoreboard players operation #be_a3 test.buff.work *= #be_neg1 test.buff.work
execute if score #be_flip test.buff.work matches 1 run scoreboard players operation #be_a4 test.buff.work *= #be_neg1 test.buff.work
execute if score #be_flip test.buff.work matches 1 run scoreboard players operation #be_a5 test.buff.work *= #be_neg1 test.buff.work
execute if score #be_flip test.buff.work matches 1 run scoreboard players operation #be_a6 test.buff.work *= #be_neg1 test.buff.work
execute if score #be_flip test.buff.work matches 1 run scoreboard players operation #be_a7 test.buff.work *= #be_neg1 test.buff.work
execute if score #be_flip test.buff.work matches 1 run scoreboard players operation #be_a8 test.buff.work *= #be_neg1 test.buff.work
execute if score #be_flip test.buff.work matches 1 run scoreboard players operation #be_a9 test.buff.work *= #be_neg1 test.buff.work
execute if score #be_flip test.buff.work matches 1 run scoreboard players operation #be_a10 test.buff.work *= #be_neg1 test.buff.work
execute if score #be_flip test.buff.work matches 1 run scoreboard players operation #be_a11 test.buff.work *= #be_neg1 test.buff.work
execute if score #be_flip test.buff.work matches 1 run scoreboard players operation #be_a12 test.buff.work *= #be_neg1 test.buff.work
execute if score #be_flip test.buff.work matches 1 run function test:buff/eval/propagate
execute if score #be_flip test.buff.work matches 1 run scoreboard players set #be_sign test.buff.work -1

execute if score #be_has_max test.buff.work matches 1 run function test:buff/eval/cap

# 範囲の境界。int は [-2^31, 2^31-1]、big は big/max・big/min と同じ [-2147483647|0000, 2147483647|9999]
scoreboard players operation #be_sgn test.buff.work = #be_sign test.buff.work
execute if score #be_big test.buff.work matches 0 run function test:buff/eval/bound_int
execute if score #be_big test.buff.work matches 1 if score #be_sgn test.buff.work matches 1.. run function test:buff/eval/bound_big_pos
execute if score #be_big test.buff.work matches 1 if score #be_sgn test.buff.work matches ..0 run function test:buff/eval/bound_big_neg
function test:buff/eval/cmp_bound

execute if score #be_big test.buff.work matches 0 if score #be_gt test.buff.work matches 1 run data modify storage test: buff_eval.result set value {ok:0b,error:"out_of_range"}
execute if score #be_big test.buff.work matches 0 if score #be_gt test.buff.work matches 1 run data remove storage test: buff_eval.work
execute if score #be_big test.buff.work matches 0 if score #be_gt test.buff.work matches 1 run return 0
execute if score #be_big test.buff.work matches 0 run return run function test:buff/eval/out_int
function test:buff/eval/out_big
