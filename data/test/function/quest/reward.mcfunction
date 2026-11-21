#> test:quest/reward
# 報酬の処理(asset.quest.<id>.reward。生成された処理の関数)を行う
# @context 報酬を受け取るプレイヤー
# @input
#   macro {id}
#       クエスト
# @within
#   function test:quest/complete
#   function test:quest/complete_main

function #oh_my_dat:please
$execute if data storage test: asset.quest.$(id).reward at @s run function test:quest/reward_run with storage test: asset.quest.$(id)
