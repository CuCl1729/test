#> test:equip/effect/magic_damage_up
# event: magic_cast。
# typeが含まれていれば(例: projectile)、詠唱者の属性ダメージをpercent%上げる
# @context 詠唱者
# @input
#   macro {type, percent}
#       詠唱する魔法(storage test: magic.player)のタイプに
# @within function test:equip/event/effect_dispatch

$execute unless data storage test: magic.player{types:["$(type)"]} run return 0

$scoreboard players set #equip_pct test.temporary $(percent)
scoreboard players add #equip_pct test.temporary 100

scoreboard players operation #big_p test.temporary = #equip_pct test.temporary
function test:damage/el_pct {who:"@s",el:"fire"}
function test:damage/el_pct {who:"@s",el:"water"}
function test:damage/el_pct {who:"@s",el:"wood"}
function test:damage/el_pct {who:"@s",el:"metal"}
function test:damage/el_pct {who:"@s",el:"earth"}
