#> test:battle/action/job_skill_dispatch
# 対応するターン制ハンドラ(test:battle/action/job_skill/handler/<kind>)へparamsをそのまま渡す
# @context 詠唱者(手番)
# @input
#   macro {kind}
#       job_work.skill_entryから展開済み
# @within function test:battle/action/job_skill_cast

$function test:battle/action/job_skill/handler/$(kind) with storage test: job_work.skill_entry.params
