#> test:job/recalc_bonus/trait
# 取得済みなら test:job/skill/passive/<種類> を params で呼ぶ(複合種類 effects があるときは各要素を順に呼ぶ)
# @context プレイヤー
# @input
#   macro {job, id, kind}
#       職業、スキル、種類
# @within function test:job/recalc_bonus/trait_loop
$execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.$(job).skills{$(id):1b} run return 0
execute if data storage test: job_work.passive_entry.effects[0] run data modify storage test: job_work.effect_queue set from storage test: job_work.passive_entry.effects
execute if data storage test: job_work.passive_entry.effects[0] run return run function test:job/recalc_bonus/trait_effect_loop
$function test:job/skill/passive/$(kind) with storage test: job_work.passive_entry.params
