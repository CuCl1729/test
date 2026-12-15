#> test:craft/custom/out/vanilla
# custom_data を付けない。loot.item に作る(個数は test:craft/custom/place_out が入れる)
# @input
#   macro {id}
#       バニラのアイテムのid(minecraft: を省いたもの)
# @within
#   function test:craft/custom/build_result
#   function test:item/refresh/k/id
#   function test:item/refresh/k/plain
#   function test:npc/cart/shop/buy_do
#   function test:npc/cart/shop/display

data remove storage test: loot.item
$data modify storage test: loot.item.id set value "minecraft:$(id)"
