#> test:battle/ui/item_check
# skillとitemは右クリックで処理しない(itemもスキルと同じく、持つとトロッコが出る。test:battle/ui/item_hover_show)。
# skillはメインハンドに持っているだけでtest:battle/ui/skill_hover_tick
# (毎tick実行)がトロッコを出す。右クリックも処理してしまうと、トロッコを開く操作と
# アイテム本体の右クリックが競合してしまうため
# attackも、敵が2体以上いる場合は同様に右クリックでは処理しない。事前召喚済みの
# 対象選択トロッコ(test:battle/ui/attack_hover_show)側で選ばせるため。敵が1体以下なら
# 対象選択が不要なので右クリックで即座に確定する(範囲攻撃剣の自動全体攻撃は撤去し、
# アクティブスキル一覧から選ぶ形に変更したため、attackの挙動は武器に関わらず常に同じ)
# @within function test:trigger/right_click/mainhand

execute unless function test:battle/ui/current_actor run return 0
scoreboard players set #enemy_count test.temporary 0
execute as @e[tag=battle_member,tag=enemy,distance=..64,scores={test.status.alive=1}] run scoreboard players add #enemy_count test.temporary 1

scoreboard players set #attack_ready test.temporary 0
execute if score #enemy_count test.temporary matches ..1 run scoreboard players set #attack_ready test.temporary 1

execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].player_data.SelectedItem.components."minecraft:custom_data".test{battle_action:"attack"} if score #attack_ready test.temporary matches 1 run function test:battle/ui/item_select {action:"attack"}
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].player_data.SelectedItem.components."minecraft:custom_data".test{battle_action:"flee"} run function test:battle/ui/item_select {action:"flee"}
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].player_data.SelectedItem.components."minecraft:custom_data".test{battle_action:"defend"} run function test:battle/ui/item_select {action:"defend"}