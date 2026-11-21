#> test:buff/from/self
# 受け手自身を付与者として storage test: buff_runtime.arg に書く(自分に掛けるバフ・付与者の場面が無いとき)
# @context 受け手
# @within
#   function test:buff/apply
#   function test:buff/from/take
#   function test:buff/migrate_src
function #oh_my_dat:please
execute store result storage test: buff_runtime.arg.caster int 1 run scoreboard players get @s OhMyDatID
data modify storage test: buff_runtime.arg.caster_uuid set from entity @s UUID
