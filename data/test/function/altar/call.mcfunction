#> test:altar/call
# 敵を呼び、test:turn ならその場で戦闘を始める。捧げ物を取るのは最後(戦闘が始まらなければ、敵を消して何も取らない)
# 実行位置 = 祭壇の中心
# @within function test:altar/offer
execute if dimension test:turn unless entity @p[distance=..8,tag=!battle_member,tag=!downed,gamemode=!spectator] run return 0
execute if dimension test:turn unless score #arena_1 test.arena.occupied matches 0 unless score #arena_2 test.arena.occupied matches 0 unless score #arena_3 test.arena.occupied matches 0 unless score #arena_4 test.arena.occupied matches 0 run return run execute as @a[distance=..8] run function test:ui/bar/say {msg:{text:"戦闘の場所が空いていない",color:"gray"}}
data modify storage test: altar_work.arg set value {}
data modify storage test: altar_work.arg.id set from storage test: altar_work.def.enemy
execute store result storage test: altar_work.arg.level int 1 run scoreboard players get #altar_lv test.temporary
function test:asset/enemy/spawn with storage test: altar_work.arg
execute as @n[tag=enemy,tag=!spawn_tagged,distance=..2] run function test:altar/mark
execute unless entity @e[tag=altar_new] run return 0
playsound minecraft:entity.elder_guardian.curse hostile @a[distance=..32] ~ ~ ~ 1 0.6
particle minecraft:witch ~ ~1 ~ 1 1 1 0 60
execute as @e[tag=altar_new] run tellraw @a[distance=..32] [{selector:"@s"},{text:" が現れた！",color:"red"}]
execute if dimension test:turn as @p[distance=..8,tag=!battle_member,tag=!downed,gamemode=!spectator] run function test:battle/start
execute if dimension test:turn unless entity @e[tag=altar_new,tag=battle_member] run return run execute as @e[tag=altar_new] run function test:spawn/discard
tag @e[tag=altar_new] remove altar_new
execute as @e[tag=altar_item,scores={test.temporary=1..}] run function test:altar/take
