#> test:magic/effect/heal_amount
# 内部。@s の hp_regene(大きな数)× effect_damage ÷ 10000(小さい方へ切り捨て)を #heal_r test.big.hi / .lo に入れる
# @context 回復する対象
# @within function test:magic/effect/heal
data modify storage test: buff_eval.arg set value {terms:[{stat:"r",percent:0}],flat:0,refs:{r:{hi:0,lo:0}},big:1b}
execute store result storage test: buff_eval.arg.refs.r.hi int 1 run scoreboard players get @s test.status.hp_regene.hi
execute store result storage test: buff_eval.arg.refs.r.lo int 1 run scoreboard players get @s test.status.hp_regene.lo
execute store result storage test: buff_eval.arg.terms[0].percent int 1 run scoreboard players get @s test.status.effect_damage
function test:buff/eval/signed
execute store result score #heal_r test.big.hi run data get storage test: buff_eval.result.hi
execute store result score #heal_r test.big.lo run data get storage test: buff_eval.result.lo
