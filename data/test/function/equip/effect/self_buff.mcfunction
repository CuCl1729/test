#> test:equip/effect/self_buff
# event: 主に damaged。
# @context 装備している人
# @input
#   macro {buff_id, stacks, chance}
#       chance%で自分にバフを付与する
# @within function test:equip/event/effect_dispatch

execute store result score #equip_roll test.temporary run function test:rng/roll {key:"equip_effect",min:1,max:100}
$execute if score #equip_roll test.temporary matches ..$(chance) run function test:buff/apply {id:"$(buff_id)",stacks:$(stacks)}
