#> test:battle/ui/skill_effect_cart_tick
# 自分のスロットが取られたか確認する
# 現在の手番と、取ったボタンの印を照合して入力を受け付ける。
# スロット番号と効果idの対応はpopulate時にdata.turn.effect_slotへ控えてある
# @context 効果選択トロッコ本体(test:tickから毎tick呼ばれる)
# @within
#   function test:battle/ui/skill_inventory_changed
#   function test:tick

execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_effect[{Slot:0b}] unless entity @s[nbt={Items:[{Slot:0b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_effect",slot:0,action:"skill_effect_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_effect[{Slot:1b}] unless entity @s[nbt={Items:[{Slot:1b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_effect",slot:1,action:"skill_effect_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_effect[{Slot:2b}] unless entity @s[nbt={Items:[{Slot:2b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_effect",slot:2,action:"skill_effect_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_effect[{Slot:3b}] unless entity @s[nbt={Items:[{Slot:3b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_effect",slot:3,action:"skill_effect_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_effect[{Slot:4b}] unless entity @s[nbt={Items:[{Slot:4b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_effect",slot:4,action:"skill_effect_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_effect[{Slot:5b}] unless entity @s[nbt={Items:[{Slot:5b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_effect",slot:5,action:"skill_effect_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_effect[{Slot:6b}] unless entity @s[nbt={Items:[{Slot:6b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_effect",slot:6,action:"skill_effect_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_effect[{Slot:7b}] unless entity @s[nbt={Items:[{Slot:7b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_effect",slot:7,action:"skill_effect_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_effect[{Slot:8b}] unless entity @s[nbt={Items:[{Slot:8b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_effect",slot:8,action:"skill_effect_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_effect[{Slot:9b}] unless entity @s[nbt={Items:[{Slot:9b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_effect",slot:9,action:"skill_effect_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_effect[{Slot:10b}] unless entity @s[nbt={Items:[{Slot:10b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_effect",slot:10,action:"skill_effect_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_effect[{Slot:11b}] unless entity @s[nbt={Items:[{Slot:11b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_effect",slot:11,action:"skill_effect_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_effect[{Slot:12b}] unless entity @s[nbt={Items:[{Slot:12b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_effect",slot:12,action:"skill_effect_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_effect[{Slot:13b}] unless entity @s[nbt={Items:[{Slot:13b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_effect",slot:13,action:"skill_effect_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_effect[{Slot:14b}] unless entity @s[nbt={Items:[{Slot:14b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_effect",slot:14,action:"skill_effect_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_effect[{Slot:15b}] unless entity @s[nbt={Items:[{Slot:15b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_effect",slot:15,action:"skill_effect_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_effect[{Slot:16b}] unless entity @s[nbt={Items:[{Slot:16b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_effect",slot:16,action:"skill_effect_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_effect[{Slot:17b}] unless entity @s[nbt={Items:[{Slot:17b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_effect",slot:17,action:"skill_effect_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_effect[{Slot:18b}] unless entity @s[nbt={Items:[{Slot:18b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_effect",slot:18,action:"skill_effect_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_effect[{Slot:19b}] unless entity @s[nbt={Items:[{Slot:19b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_effect",slot:19,action:"skill_effect_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_effect[{Slot:20b}] unless entity @s[nbt={Items:[{Slot:20b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_effect",slot:20,action:"skill_effect_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_effect[{Slot:21b}] unless entity @s[nbt={Items:[{Slot:21b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_effect",slot:21,action:"skill_effect_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_effect[{Slot:22b}] unless entity @s[nbt={Items:[{Slot:22b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_effect",slot:22,action:"skill_effect_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_effect[{Slot:23b}] unless entity @s[nbt={Items:[{Slot:23b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_effect",slot:23,action:"skill_effect_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_effect[{Slot:24b}] unless entity @s[nbt={Items:[{Slot:24b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_effect",slot:24,action:"skill_effect_minecart_toggle"}
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_effect[{Slot:25b}] unless entity @s[nbt={Items:[{Slot:25b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_effect",slot:25,action:"skill_effect_minecart_toggle"}

# 詠唱ボタンはスロット26(0〜25は効果)
execute if data entity @n[tag=battle_marker,distance=..64] data.turn.menus.skill_effect[{Slot:26b}] unless entity @s[nbt={Items:[{Slot:26b}]}] run return run function test:battle/ui/cart_pick {screen:"skill_effect",slot:26,action:"skill_effect_minecart_resolve"}
