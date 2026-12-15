#> test:debug/item_ver
# 手に持ったアイテムの版(custom_data.test.ver、無ければ0)と今の版を出す
# @context 操作したプレイヤー
# @within function test:debug/menu/page/item

execute store result score #iv_v test.temporary run data get entity @s SelectedItem.components."minecraft:custom_data".test.ver
tellraw @s [{text:"[DEBUG] 手のアイテムの版 ",color:"gray"},{score:{name:"#iv_v",objective:"test.temporary"},color:"aqua"},{text:" / 今の版 ",color:"gray"},{score:{name:"#item_ver",objective:"test.constant"},color:"aqua"}]
