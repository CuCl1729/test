#> test:buff/from/push
# 付与者の場面を始める。今の場面(storage test: buff_from。無いこともある)を積みに退避して空にする。
# 必ず test:buff/from/end と対で使う(入れ子の場面が外側の場面を消さないため)。
# 付与者を置くのは test:buff/from/set(付与者として実行)。いつも置けるなら test:buff/from/live 1つで済む
# @within
#   function test:battle/action/attack/hit_buff
#   function test:buff/from/live
#   function test:enchant/battle/hit_fx
#   function test:magic/beam/auto_tick
#   function test:magic/field/member/members
#   function test:magic/field/pulse/body
#   function test:magic/projectile/buff_from
#   function test:projectile/move
execute unless data storage test: buff_from_stack run data modify storage test: buff_from_stack set value []
data modify storage test: buff_from_stack prepend value {}
data modify storage test: buff_from_stack[0].v set from storage test: buff_from
data remove storage test: buff_from
