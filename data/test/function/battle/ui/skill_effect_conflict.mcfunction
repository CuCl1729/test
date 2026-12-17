#> test:battle/ui/skill_effect_conflict
# 競合グループ conflict の要素の選択をすべて外す(呼び出し元がこのあと選んだ要素だけを入れ直す)
# @context 選んでいるプレイヤー(oh_my_dat はその人を指している)
# @input
#   macro {conflict}
#       競合グループ
# @within
#   function test:battle/ui/skill_effect_minecart_toggle_apply
#   function test:battle/ui/skill_effect_toggle
data modify storage test: registry_work.conflict_clear set value []
$data modify storage test: registry_work.conflict_clear append from storage test: asset.magic.effects[{conflict:"$(conflict)"}]
function test:battle/ui/skill_effect_conflict_loop
