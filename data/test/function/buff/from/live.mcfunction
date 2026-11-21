#> test:buff/from/live
# 付与者の場面を始めて、@s を付与者に置く(test:buff/from/push + set)。
# 相手に掛け終わったら必ず test:buff/from/end で閉じること
# @context 付与者
# @within
#   function test:attack/damage
#   function test:battle/action/skill_cast/apply_aoe
#   function test:battle/action/skill_cast/apply_projectile
#   function test:battle/enemy_ai/gimmick/curse
#   function test:battle/enemy_ai/gimmick/rally
#   function test:equip/effect/apply_buff
#   function test:magic/aoe/cast_body
#   function test:magic/beam/tick
function test:buff/from/push
function test:buff/from/set
