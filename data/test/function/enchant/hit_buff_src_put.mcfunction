#> test:enchant/hit_buff_src_put
# 付与者は今の場面
# @context 相手
# @input
#   macro {id, stacks, key}
#       そのキーのぶんとして掛ける(または時間を保つ)
# @within function test:enchant/hit_buff_src_one
$data modify storage test: ench_hit.src_arg set value {id:"$(id)",stacks:$(stacks),key:"$(key)",duration:1,initial:1b}
$data modify storage test: ench_hit.src_arg.duration set from storage test: asset.buff.types[{id:"$(id)"}].duration
function test:buff/apply_source with storage test: ench_hit.src_arg
# 場の効果で付けた相手は、場が中にいる人として覚える(出たら外すため。test:magic/field/pulse_body)
tag @s add ench_src_hit
