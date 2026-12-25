#> test:equip/recalc/add_entry
# storage test: equip_work.entry.value を×100して test.equip.<type> に足す
# (test.equip.<type>が無い種類は、目的変数が無いのでこの行だけが失敗して足されない)
# @context プレイヤー
# @input
#   macro {type}
#       ステータスの種類
# @within
#   function test:equip/recalc/add_item
#   function test:equip/recalc/entry_loop

execute store result score #equip_v test.temporary run data get storage test: equip_work.entry.value 100
$execute if data storage test: asset.big_add.$(type) run return run function test:equip/recalc/add_entry_big {type:"$(type)"}
$scoreboard players operation @s test.equip.$(type) += #equip_v test.temporary
