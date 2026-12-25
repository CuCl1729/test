#> test:buff/from/cast
# 今の魔法(magic.player)を当てる場面を開く: 付与者は @s、命中時の効果は魔法のエンチャント(data.ench)。閉じるのは test:buff/from/end
# @context 詠唱者
# @within
#   function test:battle/action/skill_cast/apply_aoe
#   function test:battle/action/skill_cast/apply_projectile
#   function test:magic/aoe/cast_body
#   function test:magic/beam/tick
function test:buff/from/live
execute if data storage test: magic.player.data.ench run data modify storage test: buff_from.ench set from storage test: magic.player.data.ench
