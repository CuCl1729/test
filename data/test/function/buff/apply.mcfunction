#> test:buff/apply
# 自分に掛けるバフの入口。付与者は受け手自身(式の参照値は受け手のもの)。
# 相手に掛けるものは test:buff/apply_list を、付与者の場面(test:buff/from/live)の中で使う。
# 新しい段を足す(段ごとに時間を持ち、上限を超えたら古い段から押し出す。BUFF_REWORK_SPEC 4)。
# レジストリに無いidは黙って無視する(付与元のtypoでエラーを撒き散らさないため)。
# @context 付与対象
# @input
#   macro {id, stacks}
#       バフid / stacks: 追加する段数(必ず指定すること)
# @within
#   function test:battle/action/defend
#   function test:battle/enemy_ai/gimmick/enrage
#   function test:consumable/effect/self_buff
#   function test:debug/give_buff
#   function test:enchant/fx/kind/buff
#   function test:equip/effect/self_buff
$execute unless data storage test: asset.buff.types[{id:"$(id)"}] run return 0
$data modify storage test: buff_runtime.arg set value {op:"grant",id:"$(id)",count:$(stacks)}
function test:buff/from/self
return run function test:buff/op
