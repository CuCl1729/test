#> test:job/skill/handler/revive
# radius 以内でダウンしている味方を1人、HP percent% で起こす。相手がいなければMPを払わない
# @context 発動するプレイヤー(職業スキル、リアルタイム)
# @input
#   macro {mp_cost, percent, radius}
#       このスキルのparams
# @within function test:job/skill/dispatch

$execute store result score #revive_found test.temporary run function test:status/revive_pick {radius:$(radius)}
execute if score #revive_found test.temporary matches 0 run return run tellraw @s [{text:"対象がいない",color:gray}]

$scoreboard players set #mp_cost test.job.work $(mp_cost)
scoreboard players operation #big_x test.temporary = #mp_cost test.job.work
execute store result score #skill_sufficient test.temporary run function test:status/mp/spend
execute if score #skill_sufficient test.temporary matches 0 run tag @a remove revive_target
execute if score #skill_sufficient test.temporary matches 0 run return run function test:status/mp/short

$execute as @a[tag=revive_target,limit=1] run function test:status/revive {percent:$(percent)}
tag @a remove revive_target
function test:job/skill/cd/start
