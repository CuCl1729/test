#> test:item/refresh/one
# storage test: item_ref.e = {slot, item} のアイテムが古い版なら、今の版にして同じ欄に戻す(個数はそのまま)
# (#iv_force が 1 なら版が今のものでも作り直す。デバッグ用)
# @context プレイヤー(オーバーワールドの 0 0 0 で)
# @within
#   function test:item/refresh/cursor
#   function test:item/refresh/equip
#   function test:item/refresh/list_one

execute store result score #iv_v test.temporary run data get storage test: item_ref.e.item.components."minecraft:custom_data".test.ver
execute if score #iv_v test.temporary = #item_ver test.constant unless score #iv_force test.temporary matches 1 run return 0
execute unless function test:item/refresh/kind run return 0
data remove storage test: loot.item.Slot
data modify storage test: loot.item.count set from storage test: item_ref.e.item.count
item replace block 0 -64 0 container.0 with minecraft:stone
data modify block 0 -64 0 Items[{Slot:0b}] merge from storage test: loot.item
function test:item/refresh/put with storage test: item_ref.e
scoreboard players add #iv_n test.temporary 1
