#> test:battle/slot/xz_player
# プレイヤーの立ち位置: x = x0+2+2×(番号%6)、z = 4−2×(番号/6)、敵の方(南)を向く
# @context プレイヤーの参加者
# @within function test:battle/slot/tp

scoreboard players operation #slot_c test.temporary %= #6 test.constant
scoreboard players operation #slot_r test.temporary /= #6 test.constant
# shortcut: 13人目からは2列目に重なる。床が14×14なので3列目は端になる。人数が増えたら床を広げる
execute if score #slot_r test.temporary matches 2.. run scoreboard players set #slot_r test.temporary 1
scoreboard players operation #slot_c test.temporary *= #2 test.constant
scoreboard players operation #slot_x0 test.temporary += #slot_c test.temporary
scoreboard players add #slot_x0 test.temporary 2
scoreboard players set #slot_z test.temporary 4
scoreboard players operation #slot_r test.temporary *= #2 test.constant
scoreboard players operation #slot_z test.temporary -= #slot_r test.temporary
data modify storage test: battle_slot set value {y:101,yaw:0}
