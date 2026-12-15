#> test:magic/table/load
# その人の並べた要素を storage test: magic_table.build に写して組み立て、作れるかを #mt_ok test.temporary(1 / 0)に入れる
# @context プレイヤー(please実行済み)
# @within
#   function test:magic/table/craft
#   function test:magic/table/open

data modify storage test: magic_table.build set value []
execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.magic_table.build[0] run data modify storage test: magic_table.build set from storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.magic_table.build
function test:magic/table/calc
function test:magic/crafter/validate
scoreboard players set #mt_ok test.temporary 0
execute if data storage test: magic_table.build[0] if data storage test: magic.loot.status.magic_type if score #combo_invalid test.temporary matches 0 run scoreboard players set #mt_ok test.temporary 1
