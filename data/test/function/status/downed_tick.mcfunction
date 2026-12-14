#> test:status/downed_tick
# 倒れている人の1tick。起きた(HP 1以上) → 戻す。[あきらめる] か、全滅(tag=downed_wipe。test:tick が先に付ける) → セーフエリアへ。
# 起きている味方が revive_radius 以内でしゃがんでいれば数え、revive_seconds 秒で revive_percent % で起きる。離れたら数え直し
# @context 倒れた人(実行位置はその人)
# @input
#   macro {revive_radius, revive_seconds, revive_percent}
# @within
#   function test:consumable/heal
#   function test:tick
execute unless score @s test.status.alive matches 0 run return run function test:status/downed_end_revived
execute if score @s test.give_up matches 1.. run return run function test:status/downed_end_return
execute if entity @s[tag=downed_wipe] run return run function test:status/downed_end_return
$execute unless entity @a[tag=!downed,gamemode=!spectator,distance=..$(revive_radius),predicate=test:sneaking] run return run scoreboard players set @s test.status.downed_timer 0
scoreboard players add @s test.status.downed_timer 1
$scoreboard players set #rv_need test.temporary $(revive_seconds)
scoreboard players operation #rv_need test.temporary *= #20 test.constant
$execute if score @s test.status.downed_timer >= #rv_need test.temporary run return run function test:status/revive {percent:$(revive_percent)}
# 残りの秒(切り上げ)を、倒れた人と起こしている人のアクションバーに出す
scoreboard players operation #rv_left test.temporary = #rv_need test.temporary
scoreboard players operation #rv_left test.temporary -= @s test.status.downed_timer
scoreboard players add #rv_left test.temporary 19
scoreboard players operation #rv_left test.temporary /= #20 test.constant
execute store success score @s test.ui.bar_shown run title @s actionbar [{text:"蘇生中 あと",color:"green"},{score:{name:"#rv_left",objective:"test.temporary"},color:"green"},{text:"秒",color:"green"}]
$execute as @a[tag=!downed,gamemode=!spectator,distance=..$(revive_radius),predicate=test:sneaking] run execute store success score @s test.ui.bar_shown run title @s actionbar [{text:"蘇生中 あと",color:"green"},{score:{name:"#rv_left",objective:"test.temporary"},color:"green"},{text:"秒",color:"green"}]
