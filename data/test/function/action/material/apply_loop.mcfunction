#> test:action/material/apply_loop
# 実行位置 = 鍛冶で生成中の武器(loot.item)。material_work.queue を先頭から1件ずつ適用し、
# 無効化(#material_invalid=1)されたか空になったら止まる。発動条件(trigger)は right_click / on_hit の2つだけ
# @within
#   function test:action/material/apply
#   function test:action/material/apply_loop

execute if score #material_invalid test.temporary matches 1 run return 0
execute unless data storage test: material_work.queue[0] run return 0

data modify storage test: material_work.entry set from storage test: material_work.queue[0]
data remove storage test: material_work.queue[0]

execute if data storage test: material_work.entry{trigger:"right_click"} run function test:action/material/right_click with storage test: material_work.entry
execute if data storage test: material_work.entry{trigger:"on_hit"} run function test:action/material/on_hit with storage test: material_work.entry
# どの特殊素材を使ったかも残す(鍛冶台で同じものが重なるとレベルが上がる)
# (技を作れずに無効になったときは loot.item が消えているので書かない)
execute if score #material_invalid test.temporary matches 0 run data modify storage test: material_work.spec set value {lv:1}
execute if score #material_invalid test.temporary matches 0 run data modify storage test: material_work.spec.id set from storage test: material_work.entry.id
execute if score #material_invalid test.temporary matches 0 run data modify storage test: loot.item.components."minecraft:custom_data".test.specials append from storage test: material_work.spec

function test:action/material/apply_loop
