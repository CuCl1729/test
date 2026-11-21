#> test:battle/ui/item_cart_tick
# 取られたスロットの消耗品を、取ったプレイヤーが使う
# (スロット番号は data.turn.item_slot の位置。test:battle/ui/item_hover_summon が並べた順)
# @context アイテムのトロッコ本体(test:tickから毎tick、at @s)
# @within function test:tick

execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.item[{Slot:0b}] unless entity @s[nbt={Items:[{Slot:0b}]}] run return run function test:battle/ui/cart_pick {screen:"item",slot:0,action:"item_pick"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.item[{Slot:1b}] unless entity @s[nbt={Items:[{Slot:1b}]}] run return run function test:battle/ui/cart_pick {screen:"item",slot:1,action:"item_pick"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.item[{Slot:2b}] unless entity @s[nbt={Items:[{Slot:2b}]}] run return run function test:battle/ui/cart_pick {screen:"item",slot:2,action:"item_pick"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.item[{Slot:3b}] unless entity @s[nbt={Items:[{Slot:3b}]}] run return run function test:battle/ui/cart_pick {screen:"item",slot:3,action:"item_pick"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.item[{Slot:4b}] unless entity @s[nbt={Items:[{Slot:4b}]}] run return run function test:battle/ui/cart_pick {screen:"item",slot:4,action:"item_pick"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.item[{Slot:5b}] unless entity @s[nbt={Items:[{Slot:5b}]}] run return run function test:battle/ui/cart_pick {screen:"item",slot:5,action:"item_pick"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.item[{Slot:6b}] unless entity @s[nbt={Items:[{Slot:6b}]}] run return run function test:battle/ui/cart_pick {screen:"item",slot:6,action:"item_pick"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.item[{Slot:7b}] unless entity @s[nbt={Items:[{Slot:7b}]}] run return run function test:battle/ui/cart_pick {screen:"item",slot:7,action:"item_pick"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.item[{Slot:8b}] unless entity @s[nbt={Items:[{Slot:8b}]}] run return run function test:battle/ui/cart_pick {screen:"item",slot:8,action:"item_pick"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.item[{Slot:9b}] unless entity @s[nbt={Items:[{Slot:9b}]}] run return run function test:battle/ui/cart_pick {screen:"item",slot:9,action:"item_pick"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.item[{Slot:10b}] unless entity @s[nbt={Items:[{Slot:10b}]}] run return run function test:battle/ui/cart_pick {screen:"item",slot:10,action:"item_pick"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.item[{Slot:11b}] unless entity @s[nbt={Items:[{Slot:11b}]}] run return run function test:battle/ui/cart_pick {screen:"item",slot:11,action:"item_pick"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.item[{Slot:12b}] unless entity @s[nbt={Items:[{Slot:12b}]}] run return run function test:battle/ui/cart_pick {screen:"item",slot:12,action:"item_pick"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.item[{Slot:13b}] unless entity @s[nbt={Items:[{Slot:13b}]}] run return run function test:battle/ui/cart_pick {screen:"item",slot:13,action:"item_pick"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.item[{Slot:14b}] unless entity @s[nbt={Items:[{Slot:14b}]}] run return run function test:battle/ui/cart_pick {screen:"item",slot:14,action:"item_pick"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.item[{Slot:15b}] unless entity @s[nbt={Items:[{Slot:15b}]}] run return run function test:battle/ui/cart_pick {screen:"item",slot:15,action:"item_pick"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.item[{Slot:16b}] unless entity @s[nbt={Items:[{Slot:16b}]}] run return run function test:battle/ui/cart_pick {screen:"item",slot:16,action:"item_pick"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.item[{Slot:17b}] unless entity @s[nbt={Items:[{Slot:17b}]}] run return run function test:battle/ui/cart_pick {screen:"item",slot:17,action:"item_pick"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.item[{Slot:18b}] unless entity @s[nbt={Items:[{Slot:18b}]}] run return run function test:battle/ui/cart_pick {screen:"item",slot:18,action:"item_pick"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.item[{Slot:19b}] unless entity @s[nbt={Items:[{Slot:19b}]}] run return run function test:battle/ui/cart_pick {screen:"item",slot:19,action:"item_pick"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.item[{Slot:20b}] unless entity @s[nbt={Items:[{Slot:20b}]}] run return run function test:battle/ui/cart_pick {screen:"item",slot:20,action:"item_pick"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.item[{Slot:21b}] unless entity @s[nbt={Items:[{Slot:21b}]}] run return run function test:battle/ui/cart_pick {screen:"item",slot:21,action:"item_pick"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.item[{Slot:22b}] unless entity @s[nbt={Items:[{Slot:22b}]}] run return run function test:battle/ui/cart_pick {screen:"item",slot:22,action:"item_pick"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.item[{Slot:23b}] unless entity @s[nbt={Items:[{Slot:23b}]}] run return run function test:battle/ui/cart_pick {screen:"item",slot:23,action:"item_pick"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.item[{Slot:24b}] unless entity @s[nbt={Items:[{Slot:24b}]}] run return run function test:battle/ui/cart_pick {screen:"item",slot:24,action:"item_pick"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.item[{Slot:25b}] unless entity @s[nbt={Items:[{Slot:25b}]}] run return run function test:battle/ui/cart_pick {screen:"item",slot:25,action:"item_pick"}
