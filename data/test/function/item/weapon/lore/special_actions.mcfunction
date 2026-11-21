#> test:item/weapon/lore/special_actions
# 右クリックの技の一覧(test.weapon_actions)を1つ1行で描く。値は test:item/weapon/lore/special_aoe と同じ並び
# @within function test:item/weapon/lore/section_special
data modify storage test: lore_work.act_q set from storage test: lore_work.data.test.weapon_actions
function test:item/weapon/lore/special_actions_loop
