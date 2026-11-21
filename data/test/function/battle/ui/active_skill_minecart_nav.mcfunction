#> test:battle/ui/active_skill_minecart_nav
# @input
#   macro {slot, label, step}
#       ページ送りのボタン(矢)を置き、押したら行くページ(今 ± 1)を cart_map に控える
# @within function test:battle/ui/active_skill_minecart_populate
scoreboard players operation #acp_p test.temporary = #acp_page test.temporary
$scoreboard players $(step) #acp_p test.temporary 1
$data modify storage test: acp.e set value {kind:"page",page:0,slot:$(slot),item:"minecraft:arrow",label:"$(label)"}
execute store result storage test: acp.e.page int 1 run scoreboard players get #acp_p test.temporary
function test:battle/ui/active_skill_minecart_put with storage test: acp.e
