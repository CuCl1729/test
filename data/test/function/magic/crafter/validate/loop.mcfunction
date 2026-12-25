#> test:magic/crafter/validate/loop
# レジストリを末尾から1件ずつ取り出し、そのタイプが使われていればconflictsを検査する
# (先頭から削ると後続要素が毎回ずれて重いため、末尾[-1]から削る)
# @within
#   function test:magic/crafter/validate/combo
#   function test:magic/crafter/validate/loop

execute unless data storage test: registry_work.type_queue[-1] run return 0

data modify storage test: registry_work.type_entry set from storage test: registry_work.type_queue[-1]
data remove storage test: registry_work.type_queue[-1]

function test:magic/crafter/validate/type with storage test: registry_work.type_entry

function test:magic/crafter/validate/loop
