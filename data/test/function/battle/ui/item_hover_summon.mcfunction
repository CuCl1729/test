#> test:battle/ui/item_hover_summon
# 持っている消耗品があればトロッコを出して並べ、無ければ actionbar で知らせる。
# トロッコには item_minecart のタグだけを付ける(skill_minecart を付けると test:battle/ui/skill_hover_hide に消される)
# @context 「アイテム」を持っているプレイヤー
# @within function test:battle/ui/item_hover_show

execute store result score #item_kinds test.temporary run function test:battle/action/item_list
execute if score #item_kinds test.temporary matches 0 run return run execute store success score @s test.ui.bar_shown run title @s actionbar {text:"使えるアイテムがない",color:"gray"}

execute anchored eyes positioned ^ ^-0.35 ^ run summon chest_minecart ~ ~ ~ {Tags:[item_minecart],NoGravity:1b,Invulnerable:1b}

data modify storage test: registry_work.item_queue set from entity @n[tag=battle_marker,distance=..64] data.turn.item_slot
scoreboard players set #item_line test.temporary 0
function test:battle/ui/item_minecart_populate_loop

execute as @n[tag=item_minecart,distance=..4] at @s run function test:battle/ui/cart_bind {screen:"item"}
