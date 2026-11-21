#> test:buff/from/snap
# storage test: buff_from を置き(場面は呼び出し元が始めておく)、今の参照値も last_refs に控える。
# 後で付与者が居なくなっても(弾が飛んでいる間にログアウトしたなど)、控えた値で計算できる。
# 参照値が取れなければ(範囲外・装備の控えが無い)控えずに置く。そのときは付与時に居なければ断られる
# @context 付与者
# @within
#   function test:buff/from/set
#   function test:magic/projectile/buff_from
data modify storage test: buff_from set value {caster:-1}
execute if score @s OhMyDatID = @s OhMyDatID store result storage test: buff_from.caster int 1 run scoreboard players get @s OhMyDatID
data modify storage test: buff_from.caster_uuid set from entity @s UUID
function test:buff/actor/reference
execute if data storage test: buff_actor.result{ok:1b} run data modify storage test: buff_from.last_refs set from storage test: buff_actor.result.refs
