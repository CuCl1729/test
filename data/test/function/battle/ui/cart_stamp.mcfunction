#> test:battle/ui/cart_stamp
# @input
#   macro {slot, epoch}
# @within function test:battle/ui/cart_stamp_loop
$data modify entity @s Items[{Slot:$(slot)b}].components."minecraft:custom_data".test.battle_input set value {epoch:$(epoch),slot:$(slot)b}
