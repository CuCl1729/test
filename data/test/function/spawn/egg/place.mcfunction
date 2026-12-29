#> test:spawn/egg/place
# エッグで出たアーマースタンドの位置(ブロック)を、湧き場所 s<n> として記録する(両マップ共通。storage test: spawn_world)
# @context エッグを使った人(実行位置はエッグで出たアーマースタンド)
# @input
#   macro {egg, level}
#       敵のid / 出す敵のレベル
# @within function test:trigger/place
execute as @n[type=armor_stand,tag=summoned,tag=spawn_egg] at @s align xyz run tp @s ~ ~ ~
data modify storage test: spawn_work.new set value {}
$data modify storage test: spawn_work.new.enemy set value "$(egg)"
$data modify storage test: spawn_work.new.level set value $(level)
# 祭壇のエッグ(test:altar/egg)だけが持つ
data modify storage test: spawn_work.new.altar set from entity @n[type=armor_stand,tag=summoned,tag=spawn_egg] data.altar
execute store result storage test: spawn_work.new.x int 1 run data get entity @n[type=armor_stand,tag=summoned,tag=spawn_egg] Pos[0]
execute store result storage test: spawn_work.new.y int 1 run data get entity @n[type=armor_stand,tag=summoned,tag=spawn_egg] Pos[1]
execute store result storage test: spawn_work.new.z int 1 run data get entity @n[type=armor_stand,tag=summoned,tag=spawn_egg] Pos[2]
kill @n[type=armor_stand,tag=summoned,tag=spawn_egg]
$execute unless data storage test: asset.enemy.$(egg) run return run tellraw @s {text:"敵「$(egg)」は無い",color:"gray"}
execute unless dimension test:action unless dimension test:turn run return run tellraw @s {text:"test:action か test:turn で置く",color:"gray"}
execute if function test:spawn/egg/taken run return run tellraw @s {text:"もう置いてある",color:"gray"}
scoreboard players add #spawn_next test.time 1
execute store result storage test: spawn_work.new.n int 1 run scoreboard players get #spawn_next test.time
function test:spawn/egg/add with storage test: spawn_work.new
