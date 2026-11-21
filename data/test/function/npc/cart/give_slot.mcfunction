#> test:npc/cart/give_slot
# そこにあるもの(プレイヤーが置いたもの)を、tag=npc_cart_clicker の人の足元に落として消す
# @context トロッコ(実行位置も @s)
# @input
#   macro {slot}
#       スロット
# @within
#   function test:npc/cart/populate_role
#   function test:npc/cart/shop/sell_run

$execute unless data entity @s Items[{Slot:$(slot)b}] run return 0
$data modify storage test: loot.item set from entity @s Items[{Slot:$(slot)b}]
data remove storage test: loot.item.Slot
$data remove entity @s Items[{Slot:$(slot)b}]
execute at @a[tag=npc_cart_clicker,limit=1] run function test:item/drop_at
