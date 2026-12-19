#> test:battle/first_strike/cast
# 戦闘前の自動発動の魔法1件を、ターン制の自動発動(test:equip/proc/cast_battle)と同じ計算で唱える。
# 範囲は戦闘に参加する敵全員(fs_foe)と、近くの戦闘外のプレイヤー、投射は叩いた敵(いなければ一番近い fs_foe)に当てる
# @context 戦闘を始める一撃を当てたプレイヤー(first_strike タグ付き)
# @within function test:equip/proc/run_entry

data modify storage test: magic.player set from storage test: equip_work.proc_queue[0].magic
execute unless function test:magic/battle_allowed run return 0

tag @s add equip_proc_casting
tellraw @a[distance=..64] ["",{selector:"@s"},{text:" の防具の魔法！",color:light_purple}]

execute if data storage test: magic.player{magic_type:"self"} run function test:battle/action/skill_cast/apply_self

tag @e[tag=fs_foe] add cast_foe
execute as @a[distance=..8] unless score @s test.battle.id matches 1.. run tag @s add cast_ally
execute unless data storage test: magic.player{magic_type:"self"} if data storage test: magic.player.aoe run function test:battle/action/skill_cast/apply_aoe
tag @e remove cast_foe
tag @a remove cast_ally

function test:battle/target/clear
execute unless data storage test: magic.player{magic_type:"self"} unless data storage test: magic.player.aoe run function test:battle/first_strike/pick
execute unless data storage test: magic.player{magic_type:"self"} unless data storage test: magic.player.aoe run function test:battle/action/skill_cast/apply_projectile
function test:battle/target/clear

tag @s remove equip_proc_casting
