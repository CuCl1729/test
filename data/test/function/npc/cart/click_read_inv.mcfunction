#> test:npc/cart/click_read_inv
# 持ち物(Shiftクリックで入った)の UI のアイテムの印を cart_work.ui に入れる
# @context プレイヤー
# @within
#   function test:npc/cart/click
#   function test:npc/cart/populate_role

data modify storage test: cart_work.ui set from entity @s Inventory[{components:{"minecraft:custom_data":{test:{shop_ui:{}}}}}].components."minecraft:custom_data".test.shop_ui
