#> test:item/refresh/scan
# 持ち物・防具・オフハンド・カーソル(と、ender が 1 ならエンダーチェスト)を1つずつ test:item/refresh/one に通し、直した数を知らせる
# @context プレイヤー(オーバーワールドの 0 0 0 で)
# @input
#   macro {ender}
#       1 ならエンダーチェストも
# @within function test:item/refresh/run

scoreboard players set #iv_n test.temporary 0
$scoreboard players set #iv_e test.temporary $(ender)
data modify storage test: item_ref.list set from entity @s Inventory
data modify storage test: item_ref.pre set value "container."
function test:item/refresh/list_loop
execute if data entity @s equipment.head.components."minecraft:custom_data" run function test:item/refresh/equip {key:"head",slot:"armor.head"}
execute if data entity @s equipment.chest.components."minecraft:custom_data" run function test:item/refresh/equip {key:"chest",slot:"armor.chest"}
execute if data entity @s equipment.legs.components."minecraft:custom_data" run function test:item/refresh/equip {key:"legs",slot:"armor.legs"}
execute if data entity @s equipment.feet.components."minecraft:custom_data" run function test:item/refresh/equip {key:"feet",slot:"armor.feet"}
execute if data entity @s equipment.offhand.components."minecraft:custom_data" run function test:item/refresh/equip {key:"offhand",slot:"weapon.offhand"}
# カーソルに持ち上げている物はプレイヤーのデータに無いので、シュルカーボックスに写して読む
item replace block 0 -64 0 container.0 from entity @s player.cursor
execute if data block 0 -64 0 Items[{Slot:0b}].components."minecraft:custom_data" run function test:item/refresh/cursor
execute if score #iv_e test.temporary matches 1 run function test:item/refresh/ender

execute if score #iv_n test.temporary matches 1.. run tellraw @s [{score:{name:"#iv_n",objective:"test.temporary"},color:"gray"},{text:"個の持ち物をアップデートしました",color:"gray"}]
