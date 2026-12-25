#> test:battle/ui/hover/item_show
# 目線の位置にトロッコを追従させ、
# 持っている消耗品を並べる(スキルの test:battle/ui/hover/skill_show と同じ形)。取ると使う(test:battle/ui/cart/tick_item)
# @context メインハンドに「アイテム」(行動アイテム)を持っているプレイヤー(at @s)
# @within function test:battle/ui/hover/skill_tick

execute unless entity @e[tag=item_minecart,distance=..3] run function test:battle/ui/hover/item_summon

execute anchored eyes positioned ^ ^-0.35 ^ run tp @e[tag=item_minecart,sort=nearest,limit=1] ~ ~ ~
