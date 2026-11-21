#> test:battle/ui/skill_effect_minecart_clear
# 拾ったままの効果アイコンをレジストリ走査で手元から片付ける
# (効果を増やしてもここは無改修)
# @context 詠唱を確定したプレイヤー
# @within
#   function test:battle/ui/clear_items
#   function test:battle/ui/skill_effect_minecart_resolve

function test:magic/registry/queue_effects
function test:battle/ui/skill_effect_minecart_clear_loop
