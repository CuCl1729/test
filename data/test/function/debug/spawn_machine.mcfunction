#> test:debug/spawn_machine
# 実行位置を一番下の段の真ん中として、その1つ上に機械の核を置く
# (debug/spawn_station と同じ形。エッグを足元に使ったのと同じ)。工場(test:factory)の外なら、エッグが返ってくる
# @input
#   macro {id}
#       機械の種類(init/asset/machine の asset.machine.<id>)
# @within function test:debug/menu/machine_button

$execute align xyz positioned ~0.5 ~0.5 ~0.5 run summon armor_stand ~ ~ ~ {Tags:["machine","summoned"],Invulnerable:1b,Invisible:1b,Marker:1b,NoGravity:1b,data:{machine:{id:"$(id)"}}}
execute as @n[tag=summoned,tag=machine] at @s run function test:machine/place
