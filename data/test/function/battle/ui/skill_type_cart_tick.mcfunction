#> test:battle/ui/skill_type_cart_tick
# 自分のスロットが取られたか確認する
# 現在の手番と、取ったボタンの印を照合して入力を受け付ける。
# スロット番号とタイプidの対応はpopulate時にdata.turn.type_slotへ控えてある
# @context タイプ選択トロッコ本体(test:tickから毎tick呼ばれる)
# @within
#   function test:battle/ui/skill_inventory_changed
#   function test:tick

execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_type[{Slot:0b}] unless entity @s[nbt={Items:[{Slot:0b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_type",slot:0,action:"skill_type_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_type[{Slot:1b}] unless entity @s[nbt={Items:[{Slot:1b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_type",slot:1,action:"skill_type_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_type[{Slot:2b}] unless entity @s[nbt={Items:[{Slot:2b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_type",slot:2,action:"skill_type_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_type[{Slot:3b}] unless entity @s[nbt={Items:[{Slot:3b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_type",slot:3,action:"skill_type_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_type[{Slot:4b}] unless entity @s[nbt={Items:[{Slot:4b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_type",slot:4,action:"skill_type_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_type[{Slot:5b}] unless entity @s[nbt={Items:[{Slot:5b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_type",slot:5,action:"skill_type_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_type[{Slot:6b}] unless entity @s[nbt={Items:[{Slot:6b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_type",slot:6,action:"skill_type_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_type[{Slot:7b}] unless entity @s[nbt={Items:[{Slot:7b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_type",slot:7,action:"skill_type_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_type[{Slot:8b}] unless entity @s[nbt={Items:[{Slot:8b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_type",slot:8,action:"skill_type_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_type[{Slot:9b}] unless entity @s[nbt={Items:[{Slot:9b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_type",slot:9,action:"skill_type_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_type[{Slot:10b}] unless entity @s[nbt={Items:[{Slot:10b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_type",slot:10,action:"skill_type_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_type[{Slot:11b}] unless entity @s[nbt={Items:[{Slot:11b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_type",slot:11,action:"skill_type_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_type[{Slot:12b}] unless entity @s[nbt={Items:[{Slot:12b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_type",slot:12,action:"skill_type_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_type[{Slot:13b}] unless entity @s[nbt={Items:[{Slot:13b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_type",slot:13,action:"skill_type_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_type[{Slot:14b}] unless entity @s[nbt={Items:[{Slot:14b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_type",slot:14,action:"skill_type_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_type[{Slot:15b}] unless entity @s[nbt={Items:[{Slot:15b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_type",slot:15,action:"skill_type_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_type[{Slot:16b}] unless entity @s[nbt={Items:[{Slot:16b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_type",slot:16,action:"skill_type_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_type[{Slot:17b}] unless entity @s[nbt={Items:[{Slot:17b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_type",slot:17,action:"skill_type_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_type[{Slot:18b}] unless entity @s[nbt={Items:[{Slot:18b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_type",slot:18,action:"skill_type_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_type[{Slot:19b}] unless entity @s[nbt={Items:[{Slot:19b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_type",slot:19,action:"skill_type_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_type[{Slot:20b}] unless entity @s[nbt={Items:[{Slot:20b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_type",slot:20,action:"skill_type_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_type[{Slot:21b}] unless entity @s[nbt={Items:[{Slot:21b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_type",slot:21,action:"skill_type_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_type[{Slot:22b}] unless entity @s[nbt={Items:[{Slot:22b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_type",slot:22,action:"skill_type_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_type[{Slot:23b}] unless entity @s[nbt={Items:[{Slot:23b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_type",slot:23,action:"skill_type_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_type[{Slot:24b}] unless entity @s[nbt={Items:[{Slot:24b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_type",slot:24,action:"skill_type_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_type[{Slot:25b}] unless entity @s[nbt={Items:[{Slot:25b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_type",slot:25,action:"skill_type_minecart_toggle"}

# 決定ボタンはスロット26(0〜25はタイプ)
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_type[{Slot:26b}] unless entity @s[nbt={Items:[{Slot:26b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_type",slot:26,action:"skill_minecart_resolve"}
