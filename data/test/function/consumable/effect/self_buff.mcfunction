#> test:consumable/effect/self_buff
# 自分にバフを付ける
# @context 使う人
# @input
#   macro {id, stacks}
#       バフのid(init/asset/buff/buffs) / stacks: 段数
# @within function test:consumable/dispatch

$function test:buff/apply {id:"$(id)",stacks:$(stacks)}
