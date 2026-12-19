#> test:item/ver/migrate/v1
# 版1: アクセサリー(金塊・エメラルドが元)を1個までしか重ならないようにする(中身が同じだと64個まで重なっていた)
# @within function test:item/ver/migrate

execute if data storage test: loot.item.components."minecraft:custom_data".equip{slot:"accessory"} run data modify storage test: loot.item.components."minecraft:max_stack_size" set value 1
