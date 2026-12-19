#> test:battle/slot/xz_enemy
# 敵の立ち位置: x = x0+2+3×(番号%4)、z = 10+2×(番号/4)、プレイヤーの方(北)を向く。ヴェックスは1マス上
# @context 敵の参加者
# @within function test:battle/slot/tp

scoreboard players operation #slot_c test.temporary %= #4 test.constant
scoreboard players operation #slot_r test.temporary /= #4 test.constant
# shortcut: 9体目からは2列目に重なる。床が14×14なので3列目は床の外になる。数が増えたら床を広げる
execute if score #slot_r test.temporary matches 2.. run scoreboard players set #slot_r test.temporary 1
scoreboard players operation #slot_c test.temporary *= #3 test.constant
scoreboard players operation #slot_x0 test.temporary += #slot_c test.temporary
scoreboard players add #slot_x0 test.temporary 2
scoreboard players set #slot_z test.temporary 10
scoreboard players operation #slot_r test.temporary *= #2 test.constant
scoreboard players operation #slot_z test.temporary += #slot_r test.temporary
data modify storage test: battle_slot set value {y:101,yaw:180}
execute if entity @s[type=vex] run data modify storage test: battle_slot.y set value 102
