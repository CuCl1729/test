#> test:job/skill/is_active
# 今のレジストリで発動できる種類なら1、パッシブ(stat_bonus とユニークスキル passive:1b)なら0、
# ノード自体がレジストリに無ければ0を返す(習得済みフラグが残っていても削除済みノードは発動させない)。
# 一覧(バンドル・戦闘のスキル一覧)と発動の入口はすべてこれで判定する(取得後にシートの種類が変わっても、今の種類で決まる)
# @input
#   macro {job, node}
#       職業スキル参照
# @within
#   function test:job/bundle/build_entry
#   function test:job/skill/is_battle_active
#   function test:job/skill/use

$execute unless data storage test: asset.job.jobs[{id:"$(job)"}].skills[{id:"$(node)"}] run return 0
$execute if data storage test: asset.job.jobs[{id:"$(job)"}].skills[{id:"$(node)",kind:"stat_bonus"}] run return 0
$execute if data storage test: asset.job.jobs[{id:"$(job)"}].skills[{id:"$(node)",passive:1b}] run return 0
return 1
