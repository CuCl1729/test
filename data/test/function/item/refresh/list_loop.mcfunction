#> test:item/refresh/list_loop
# storage test: item_ref.list(Slot の付いたアイテムの一覧)の custom_data の付いたものを、欄 <item_ref.pre><Slot> として直す
# @context プレイヤー(オーバーワールドの 0 0 0 で)
# @within
#   function test:item/refresh/ender
#   function test:item/refresh/list_loop
#   function test:item/refresh/scan

execute unless data storage test: item_ref.list[0] run return 0
execute if data storage test: item_ref.list[0].components."minecraft:custom_data" run function test:item/refresh/list_one
data remove storage test: item_ref.list[0]
function test:item/refresh/list_loop
