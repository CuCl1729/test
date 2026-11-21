#> test:magic/field/periodic_setup
# 出したばかりの場(tag=field_new)を一定間隔の発生源にする。chain_work.peek = 次のつなぎ。
# test:magic/chain/next は @s の data.chain などを直接読むので、場の段(data.field)とは別に上の階層へ写す
# @context 持ち主
# @within function test:magic/field/spawn
execute as @n[type=armor_stand,tag=field_new] run tag @s add field_periodic
data modify entity @n[type=armor_stand,tag=field_new] data.chain set from storage test: magic.player.chain
data modify entity @n[type=armor_stand,tag=field_new] data.uid set from storage test: magic.player.uid
data modify entity @n[type=armor_stand,tag=field_new] data.cast set from storage test: magic.player.cast
execute if data storage test: magic.player.data.action run data modify entity @n[type=armor_stand,tag=field_new] data.action set from storage test: magic.player.data.action
data modify entity @n[type=armor_stand,tag=field_new] data.periodic.behavior set from storage test: chain_work.peek.link_behavior
function test:magic/periodic/interval with storage test: chain_work.peek.link_params
execute store result entity @n[type=armor_stand,tag=field_new] data.periodic.interval_ticks int 1 run scoreboard players get #periodic_result test.temporary
execute store result score @n[type=armor_stand,tag=field_new] test.periodic.timer run scoreboard players get #periodic_result test.temporary
execute store result score @n[type=armor_stand,tag=field_new] test.periodic.count run data get storage test: chain_work.peek.link_params.count
