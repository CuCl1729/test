#> test:battle/ui/skill_effect_visible_requires
# 選択中なら表示可にする
# @input
#   macro {requires_type}
#       この効果が前提とするタイプid
# @within function test:battle/ui/skill_effect_visible

$execute if data storage test: registry_work.combo.type_flags{$(requires_type):1b} run scoreboard players set #effect_visible test.temporary 1
