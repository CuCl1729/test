#> test:job/station/populate_tree_loop
# registry_work.tree_queueを末尾から詰める
# (スロット1〜7に詰める。8件目以降は次のページ)
# @context Jobステーション本体
# @input
#   macro {id}
#       表示対象の職業id
# @within
#   function test:job/station/populate_tree_load
#   function test:job/station/populate_tree_loop

execute unless data storage test: registry_work.tree_queue[-1] run return 0
execute if score #tree_slot test.temporary matches 8.. run return 0

data modify storage test: registry_work.tree_entry set from storage test: registry_work.tree_queue[-1]
data remove storage test: registry_work.tree_queue[-1]

$data modify storage test: registry_work.tree_entry.job set value "$(id)"
execute store result storage test: registry_work.tree_entry.slot int 1 run scoreboard players get #tree_slot test.temporary
function test:job/station/populate_tree_slot with storage test: registry_work.tree_entry

scoreboard players add #tree_slot test.temporary 1
$function test:job/station/populate_tree_loop {id:"$(id)"}
