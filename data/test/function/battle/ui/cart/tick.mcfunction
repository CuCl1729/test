#> test:battle/ui/cart/tick
# 並べたとき(test:battle/ui/cart/bind の控え)と中身が同じなら何もしない。無くなった枠があれば、最初の1つを取った人を調べる
# @context トロッコ(その位置で)
# @input
#   macro {screen, action, at, confirm}
#       screen: 控えの名前、action: 取った人で呼ぶ test:battle/ui/<action> {index:<枠>}
#       at, confirm: 決定ボタンの枠と、その枠だけで呼ぶもの(無い画面は -1 と "")
# @within
#   function test:battle/ui/cart/tick_active_skill
#   function test:battle/ui/cart/tick_item
#   function test:battle/ui/cart/tick_skill_effect
#   function test:battle/ui/cart/tick_skill_type
#   function test:battle/ui/cart/tick_target
data remove storage test: battle_ui.menu
$data modify storage test: battle_ui.menu set from entity @n[tag=battle_marker,distance=..64] data.turn.menus.$(screen)
data modify storage test: battle_ui.now set from entity @s Items
execute store success score #cart_changed test.temporary run data modify storage test: battle_ui.now set from storage test: battle_ui.menu
execute if score #cart_changed test.temporary matches 0 run return 0
data modify storage test: battle_ui.now set from entity @s Items
$execute if data storage test: battle_ui.menu[{Slot:0b}] unless data storage test: battle_ui.now[{Slot:0b}] run return run function test:battle/ui/cart/pick {screen:"$(screen)",slot:0,action:"$(action)",at:$(at),confirm:"$(confirm)"}
$execute if data storage test: battle_ui.menu[{Slot:1b}] unless data storage test: battle_ui.now[{Slot:1b}] run return run function test:battle/ui/cart/pick {screen:"$(screen)",slot:1,action:"$(action)",at:$(at),confirm:"$(confirm)"}
$execute if data storage test: battle_ui.menu[{Slot:2b}] unless data storage test: battle_ui.now[{Slot:2b}] run return run function test:battle/ui/cart/pick {screen:"$(screen)",slot:2,action:"$(action)",at:$(at),confirm:"$(confirm)"}
$execute if data storage test: battle_ui.menu[{Slot:3b}] unless data storage test: battle_ui.now[{Slot:3b}] run return run function test:battle/ui/cart/pick {screen:"$(screen)",slot:3,action:"$(action)",at:$(at),confirm:"$(confirm)"}
$execute if data storage test: battle_ui.menu[{Slot:4b}] unless data storage test: battle_ui.now[{Slot:4b}] run return run function test:battle/ui/cart/pick {screen:"$(screen)",slot:4,action:"$(action)",at:$(at),confirm:"$(confirm)"}
$execute if data storage test: battle_ui.menu[{Slot:5b}] unless data storage test: battle_ui.now[{Slot:5b}] run return run function test:battle/ui/cart/pick {screen:"$(screen)",slot:5,action:"$(action)",at:$(at),confirm:"$(confirm)"}
$execute if data storage test: battle_ui.menu[{Slot:6b}] unless data storage test: battle_ui.now[{Slot:6b}] run return run function test:battle/ui/cart/pick {screen:"$(screen)",slot:6,action:"$(action)",at:$(at),confirm:"$(confirm)"}
$execute if data storage test: battle_ui.menu[{Slot:7b}] unless data storage test: battle_ui.now[{Slot:7b}] run return run function test:battle/ui/cart/pick {screen:"$(screen)",slot:7,action:"$(action)",at:$(at),confirm:"$(confirm)"}
$execute if data storage test: battle_ui.menu[{Slot:8b}] unless data storage test: battle_ui.now[{Slot:8b}] run return run function test:battle/ui/cart/pick {screen:"$(screen)",slot:8,action:"$(action)",at:$(at),confirm:"$(confirm)"}
$execute if data storage test: battle_ui.menu[{Slot:9b}] unless data storage test: battle_ui.now[{Slot:9b}] run return run function test:battle/ui/cart/pick {screen:"$(screen)",slot:9,action:"$(action)",at:$(at),confirm:"$(confirm)"}
$execute if data storage test: battle_ui.menu[{Slot:10b}] unless data storage test: battle_ui.now[{Slot:10b}] run return run function test:battle/ui/cart/pick {screen:"$(screen)",slot:10,action:"$(action)",at:$(at),confirm:"$(confirm)"}
$execute if data storage test: battle_ui.menu[{Slot:11b}] unless data storage test: battle_ui.now[{Slot:11b}] run return run function test:battle/ui/cart/pick {screen:"$(screen)",slot:11,action:"$(action)",at:$(at),confirm:"$(confirm)"}
$execute if data storage test: battle_ui.menu[{Slot:12b}] unless data storage test: battle_ui.now[{Slot:12b}] run return run function test:battle/ui/cart/pick {screen:"$(screen)",slot:12,action:"$(action)",at:$(at),confirm:"$(confirm)"}
$execute if data storage test: battle_ui.menu[{Slot:13b}] unless data storage test: battle_ui.now[{Slot:13b}] run return run function test:battle/ui/cart/pick {screen:"$(screen)",slot:13,action:"$(action)",at:$(at),confirm:"$(confirm)"}
$execute if data storage test: battle_ui.menu[{Slot:14b}] unless data storage test: battle_ui.now[{Slot:14b}] run return run function test:battle/ui/cart/pick {screen:"$(screen)",slot:14,action:"$(action)",at:$(at),confirm:"$(confirm)"}
$execute if data storage test: battle_ui.menu[{Slot:15b}] unless data storage test: battle_ui.now[{Slot:15b}] run return run function test:battle/ui/cart/pick {screen:"$(screen)",slot:15,action:"$(action)",at:$(at),confirm:"$(confirm)"}
$execute if data storage test: battle_ui.menu[{Slot:16b}] unless data storage test: battle_ui.now[{Slot:16b}] run return run function test:battle/ui/cart/pick {screen:"$(screen)",slot:16,action:"$(action)",at:$(at),confirm:"$(confirm)"}
$execute if data storage test: battle_ui.menu[{Slot:17b}] unless data storage test: battle_ui.now[{Slot:17b}] run return run function test:battle/ui/cart/pick {screen:"$(screen)",slot:17,action:"$(action)",at:$(at),confirm:"$(confirm)"}
$execute if data storage test: battle_ui.menu[{Slot:18b}] unless data storage test: battle_ui.now[{Slot:18b}] run return run function test:battle/ui/cart/pick {screen:"$(screen)",slot:18,action:"$(action)",at:$(at),confirm:"$(confirm)"}
$execute if data storage test: battle_ui.menu[{Slot:19b}] unless data storage test: battle_ui.now[{Slot:19b}] run return run function test:battle/ui/cart/pick {screen:"$(screen)",slot:19,action:"$(action)",at:$(at),confirm:"$(confirm)"}
$execute if data storage test: battle_ui.menu[{Slot:20b}] unless data storage test: battle_ui.now[{Slot:20b}] run return run function test:battle/ui/cart/pick {screen:"$(screen)",slot:20,action:"$(action)",at:$(at),confirm:"$(confirm)"}
$execute if data storage test: battle_ui.menu[{Slot:21b}] unless data storage test: battle_ui.now[{Slot:21b}] run return run function test:battle/ui/cart/pick {screen:"$(screen)",slot:21,action:"$(action)",at:$(at),confirm:"$(confirm)"}
$execute if data storage test: battle_ui.menu[{Slot:22b}] unless data storage test: battle_ui.now[{Slot:22b}] run return run function test:battle/ui/cart/pick {screen:"$(screen)",slot:22,action:"$(action)",at:$(at),confirm:"$(confirm)"}
$execute if data storage test: battle_ui.menu[{Slot:23b}] unless data storage test: battle_ui.now[{Slot:23b}] run return run function test:battle/ui/cart/pick {screen:"$(screen)",slot:23,action:"$(action)",at:$(at),confirm:"$(confirm)"}
$execute if data storage test: battle_ui.menu[{Slot:24b}] unless data storage test: battle_ui.now[{Slot:24b}] run return run function test:battle/ui/cart/pick {screen:"$(screen)",slot:24,action:"$(action)",at:$(at),confirm:"$(confirm)"}
$execute if data storage test: battle_ui.menu[{Slot:25b}] unless data storage test: battle_ui.now[{Slot:25b}] run return run function test:battle/ui/cart/pick {screen:"$(screen)",slot:25,action:"$(action)",at:$(at),confirm:"$(confirm)"}
$execute if data storage test: battle_ui.menu[{Slot:26b}] unless data storage test: battle_ui.now[{Slot:26b}] run return run function test:battle/ui/cart/pick {screen:"$(screen)",slot:26,action:"$(action)",at:$(at),confirm:"$(confirm)"}
