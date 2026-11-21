#> test:battle/ui/cart_holder
# 実際にアイコンを持つ人だけを処理する。地面へ捨てたアイコンも無効にする。
# @context トロッコ
# @input
#   macro {epoch, slot, action}
# @within function test:battle/ui/cart_pick
$execute as @a[distance=..8] at @s if items entity @s player.cursor *[minecraft:custom_data~{test:{battle_input:{epoch:$(epoch),slot:$(slot)b}}}] run function test:battle/ui/cart_answer {action:"$(action)",slot:$(slot),epoch:$(epoch)}
$execute as @a[distance=..8] at @s if items entity @s container.* *[minecraft:custom_data~{test:{battle_input:{epoch:$(epoch),slot:$(slot)b}}}] run function test:battle/ui/cart_answer {action:"$(action)",slot:$(slot),epoch:$(epoch)}
$execute as @e[type=item,distance=..8] if items entity @s contents *[minecraft:custom_data~{test:{battle_input:{epoch:$(epoch),slot:$(slot)b}}}] run kill @s
