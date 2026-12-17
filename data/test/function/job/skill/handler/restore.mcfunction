#> test:job/skill/handler/restore
# 自分の HP か MP を回復する(最大値 × percent% + flat。test:consumable/heal と同じ計算)
# @context 使うプレイヤー
# @input
#   macro {resource, percent, flat}
#       resource: hp | mp
# @within
#   function test:battle/action/job_skill/handler/restore
#   function test:job/skill/dispatch
$data modify storage test: job_work.restore set value "$(resource)"
execute if score @s test.job.blood_rate matches 1.. if data storage test: job_work{restore:"mp"} run return run function test:job/skill/blood_no_mp
$function test:consumable/heal {stat:"$(resource)",percent:$(percent),flat:$(flat)}
function test:job/skill/cd/start
