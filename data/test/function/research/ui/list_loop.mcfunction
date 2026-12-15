#> test:research/ui/list_loop
# research_work.ids(研究のid)を1件ずつ、一覧のボタンにする
# @context プレイヤー(oh_my_dat は @s を指している)
# @within
#   function test:research/ui/list
#   function test:research/ui/list_loop

execute unless data storage test: research_work.ids[0] run return 0
data modify storage test: research_work.ia set value {id:""}
data modify storage test: research_work.ia.id set from storage test: research_work.ids[0]
function test:research/ui/list_item with storage test: research_work.ia
data remove storage test: research_work.ids[0]
function test:research/ui/list_loop
