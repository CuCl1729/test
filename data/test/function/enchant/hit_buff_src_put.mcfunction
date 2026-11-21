#> test:enchant/hit_buff_src_put
# @s = 相手。@macro id / stacks / key: そのキーのぶんとして掛ける(または時間を保つ)。付与者は今の場面
$data modify storage test: ench_hit.src_arg set value {id:"$(id)",stacks:$(stacks),key:"$(key)",duration:1,initial:1b}
$data modify storage test: ench_hit.src_arg.duration set from storage test: asset.buff.types[{id:"$(id)"}].duration
function test:buff/apply_source with storage test: ench_hit.src_arg
