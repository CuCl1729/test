#> test:magic/timer/spawn
# 実行位置・向き = 待つ所。magic.player = 今の段(自己か一瞬の範囲)、chain_work.peek = 次の「時間で」。
#           / timer_fixed(一瞬の範囲。中心に残る)。
# 見えない目印を置き、つなぎの秒数のあとに次の段を始める(test:magic/timer/tick)
# @context 持ち主
# @input
#   macro {tag}
#       timer_follow(自己。持ち主について動き、起動のときの持ち主の位置と向きで出す)
# @within
#   function test:magic/aoe/cast_body
#   function test:magic/self/cast
execute unless function test:magic/root/can_spawn run return 0

summon armor_stand ~ ~ ~ {Tags:["magic_timer","timer_new"],Marker:1b,Invisible:1b,NoGravity:1b,Invulnerable:1b,Small:1b}
teleport @n[type=armor_stand,tag=timer_new] ~ ~ ~ ~ ~
$tag @n[type=armor_stand,tag=timer_new] add $(tag)

data modify entity @n[type=armor_stand,tag=timer_new] data.chain set from storage test: magic.player.chain
data modify entity @n[type=armor_stand,tag=timer_new] data.uid set from storage test: magic.player.uid
data modify entity @n[type=armor_stand,tag=timer_new] data.cast set from storage test: magic.player.cast
execute if data storage test: magic.player.data.action run data modify entity @n[type=armor_stand,tag=timer_new] data.action set from storage test: magic.player.data.action

scoreboard players operation @n[type=armor_stand,tag=timer_new] test.owner = @s OhMyDatID
execute store result score @n[type=armor_stand,tag=timer_new] test.device.timer run data get storage test: chain_work.peek.link_params.seconds 20

execute if data storage test: magic.player.root as @n[type=armor_stand,tag=timer_new] run function test:magic/root/retain with storage test: magic.player.root
tag @n[type=armor_stand,tag=timer_new] remove timer_new
