#> test:battle/ui/skill_effect_conflict_loop
# registry_work.conflict_clear の末尾から1つずつ選択を外す
# @context 選んでいるプレイヤー
# @within
#   function test:battle/ui/skill_effect_conflict
#   function test:battle/ui/skill_effect_conflict_loop
execute unless data storage test: registry_work.conflict_clear[-1] run return 0
function test:battle/ui/skill_effect_conflict_off with storage test: registry_work.conflict_clear[-1]
data remove storage test: registry_work.conflict_clear[-1]
function test:battle/ui/skill_effect_conflict_loop
