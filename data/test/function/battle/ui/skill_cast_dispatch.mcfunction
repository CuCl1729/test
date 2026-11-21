#> test:battle/ui/skill_cast_dispatch
# @context 詠唱するプレイヤー
# @input
#   macro {delivery}
#       届け方のタイプid
# @within function test:battle/ui/skill_effect_cast

$function test:battle/action/skill_cast/$(delivery)
