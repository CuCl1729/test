#> test:magic/field/member/ench_member
# 場の効果でエンチャントの命中時のバフを付けた相手を、場の中にいる人(data.members)として覚える。
# 記録の ench にそのバフの一覧を持ち、出たとき・場が終わったときに鍵 ef<場の番号> のぶんを外す
# @context 付けた相手(場は tag=field_self)
# @within function test:magic/field/pulse/body
execute unless score @s test.magic.eid matches 1.. run scoreboard players add #eid test.time 1
execute unless score @s test.magic.eid matches 1.. run scoreboard players operation @s test.magic.eid = #eid test.time
execute store result storage test: field_work.em.e int 1 run scoreboard players get @s test.magic.eid
function test:magic/field/member/ench_member_put with storage test: field_work.em
