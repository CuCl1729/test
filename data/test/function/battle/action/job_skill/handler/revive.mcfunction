#> test:battle/action/job_skill/handler/revive
# 同じ戦闘で倒れている味方を1人、HP percent% で起こす。相手がいなければ何も使わずに行動の選び直しに戻す
# @context 詠唱者(手番)
# @input
#   macro {mp_cost, percent, radius}
#       このスキルのparams(radius はリアルタイム用で、ここでは使わない)
# @within function test:battle/action/job_skill_dispatch

$execute store result score #revive_found test.temporary run function test:status/revive_pick {radius:$(radius)}
execute if score #revive_found test.temporary matches 0 run return run function test:battle/action/no_target

$scoreboard players set #mp_cost test.job.work $(mp_cost)
scoreboard players operation #big_x test.temporary = #mp_cost test.job.work
execute store result score #skill_sufficient test.temporary run function test:status/mp/spend
execute if score #skill_sufficient test.temporary matches 0 run tag @a remove revive_target
execute if score #skill_sufficient test.temporary matches 0 run function test:status/mp/short
execute if score #skill_sufficient test.temporary matches 0 run return run function test:battle/action/mp_short

tellraw @a[distance=..64] ["",{selector:"@s"},{text:" のスキル！",color:gold}]
$execute as @a[tag=revive_target,limit=1] run function test:status/revive {percent:$(percent)}
tag @a remove revive_target
function test:job/skill/cd/start

function test:battle/turn_end
