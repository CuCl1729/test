#> test:item/ver/migrate/v2
# 版2: 武器を1個までしか重ならないようにする(木の棒が元の木の杖が重なっていた)
# @within function test:item/ver/migrate

execute if data storage test: loot.item.components."minecraft:custom_data".base_status run data modify storage test: loot.item.components."minecraft:max_stack_size" set value 1
