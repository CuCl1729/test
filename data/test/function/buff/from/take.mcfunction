#> test:buff/from/take
# 内部。@s = 受け手。storage test: buff_from(付与者の場面)があればそれを、無ければ受け手自身を
# 付与者として storage test: buff_runtime.arg に書く
execute unless data storage test: buff_from.caster run return run function test:buff/from/self
data modify storage test: buff_runtime.arg.caster set from storage test: buff_from.caster
execute if data storage test: buff_from.caster_uuid run data modify storage test: buff_runtime.arg.caster_uuid set from storage test: buff_from.caster_uuid
execute if data storage test: buff_from.last_refs run data modify storage test: buff_runtime.arg.last_refs set from storage test: buff_from.last_refs
