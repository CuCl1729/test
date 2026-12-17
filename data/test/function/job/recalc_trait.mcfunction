#> test:job/recalc_trait
# 取得済みなら test:job/skill/passive/<種類> を params で呼ぶ
# @context プレイヤー
# @input
#   macro {job, id, kind}
#       職業、スキル、種類
# @within function test:job/recalc_trait_loop
$execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.$(job).skills{$(id):1b} run return 0
$function test:job/skill/passive/$(kind) with storage test: job_work.passive_entry.params
