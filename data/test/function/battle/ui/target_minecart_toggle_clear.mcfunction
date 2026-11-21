#> test:battle/ui/target_minecart_toggle_clear
# $(clear_turn_order) = クリアする対象アイコンのturn_order
# @context プレイヤー
# @input
#   macro {clear_turn_order}
# @within
#   function test:battle/ui/clear_items_pick_loop
#   function test:battle/ui/target_minecart_toggle

$clear @s minecraft:arrow[custom_data~{test:{target_pick:$(clear_turn_order)}}]
