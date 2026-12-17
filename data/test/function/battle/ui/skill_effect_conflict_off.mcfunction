#> test:battle/ui/skill_effect_conflict_off
# @context 選んでいるプレイヤー
# @input
#   macro {id}
#       選択を外す要素
# @within function test:battle/ui/skill_effect_conflict_loop
$data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.magic.select.effect.$(id) set value 0
