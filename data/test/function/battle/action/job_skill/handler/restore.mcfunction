#> test:battle/action/job_skill/handler/restore
# 回復は文脈に依存しないので、リアルタイムのハンドラを使って手番を終える
# @context 手番のプレイヤー
# @input
#   macro {resource, percent, flat}
#       resource: hp | mp
# @within function test:battle/action/job_skill_dispatch
$data modify storage test: job_work.restore set value "$(resource)"
execute if score @s test.job.blood_rate matches 1.. if data storage test: job_work{restore:"mp"} run function test:job/skill/blood_no_mp
execute if score @s test.job.blood_rate matches 1.. if data storage test: job_work{restore:"mp"} run return run function test:battle/action/mp_short
tellraw @a[distance=..64] ["",{selector:"@s"},{text:" のスキル！",color:gold}]
$function test:job/skill/handler/restore {resource:"$(resource)",percent:$(percent),flat:$(flat)}
function test:battle/turn_end
