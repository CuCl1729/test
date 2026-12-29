#> test:item/weapon/lore/special/fx_loop
# 改造と特殊合成の効果を1行ずつ。文(text)はシートの「説明」から生成スクリプトが作ったもの
# @within
#   function test:item/weapon/lore/section/special
#   function test:item/weapon/lore/special/fx_loop

execute unless data storage test: lore_work.fx_q[0] run return 0
data modify storage test: loot.item.components."minecraft:lore" append from storage test: lore_work.fx_q[0].text
data remove storage test: lore_work.fx_q[0]
function test:item/weapon/lore/special/fx_loop
