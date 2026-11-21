#> test:battle/ui/item_hover_hide
# アイテムのトロッコを消す(無ければ何もしない)
# @context メインハンドが「アイテム」でなくなったプレイヤー
# @within function test:battle/ui/skill_hover_tick

execute as @e[tag=item_minecart,distance=..8] run data remove entity @s Items
kill @e[tag=item_minecart,distance=..8]
