#> test:buff/from/set
# 今の場面の付与者を storage test: buff_from に置く(場面は test:buff/from/push で始めておく)。
# 番号(OhMyDatID)が無い者は後から探せないので、今の参照値を控える(test:buff/from/snap)
# @context 付与者
# @within
#   function test:battle/action/attack_hit_buff
#   function test:buff/from/live
#   function test:enchant/battle_hit_fx
#   function test:magic/beam/auto_tick
#   function test:magic/field/members
#   function test:magic/field/pulse_body
#   function test:projectile/move_body
execute unless score @s OhMyDatID = @s OhMyDatID run return run function test:buff/from/snap
data modify storage test: buff_from set value {}
execute store result storage test: buff_from.caster int 1 run scoreboard players get @s OhMyDatID
data modify storage test: buff_from.caster_uuid set from entity @s UUID
