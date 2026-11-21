#> test:battle/ui/active_skill_minecart_populate_slot
# acp.q[0](一覧の1件)をトロッコに1つ置き、cart_map に控える。見た目は 魔法… 本 / 武器の技 鉄の剣 / 職業スキル ネザースター
# @within function test:battle/ui/active_skill_minecart_populate_loop
data modify storage test: acp.e set from storage test: acp.q[0]
scoreboard players operation #acp_slot test.temporary = #acp_i test.temporary
scoreboard players operation #acp_slot test.temporary -= #acp_from test.temporary
execute store result storage test: acp.e.slot int 1 run scoreboard players get #acp_slot test.temporary
data modify storage test: acp.e.item set value "minecraft:nether_star"
execute if data storage test: acp.e{kind:"magic"} run data modify storage test: acp.e.item set value "minecraft:enchanted_book"
execute if data storage test: acp.e{kind:"weapon"} run data modify storage test: acp.e.item set value "minecraft:iron_sword"
function test:battle/ui/active_skill_minecart_put with storage test: acp.e
