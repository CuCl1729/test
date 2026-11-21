#> test:item/material/give_hits
# battle.temporary.material_hits({id,count}の一覧)を1件ずつ渡す(test:item/material/give)
# @context 報酬を受け取るプレイヤー
# @within function test:battle/grant_reward_to_player

data modify storage test: item_work.material_give_queue set value []
data modify storage test: item_work.material_give_queue set from storage test: battle.temporary.material_hits
function test:item/material/give_hits_loop
