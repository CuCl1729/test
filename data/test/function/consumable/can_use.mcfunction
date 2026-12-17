#> test:consumable/can_use
# 今使って意味があれば1、無ければ0を返す(0ならアイテムを減らさない)。
# 蘇生(revive)は、起こす相手がいなければ0。ほかの効果はいつでも1
# @context 使う人
# @input
#   macro {id}
#       消耗品のid
# @within
#   function test:battle/action/item_use
#   function test:equip/proc/consume

# 血の契約のあいだはMPを回復する消耗品を使わない
$execute if score @s test.job.blood_rate matches 1.. if data storage test: asset.consumable.$(id).effect{kind:"heal_mp"} run return 0
$execute unless data storage test: asset.consumable.$(id).effect{kind:"revive"} run return 1
$execute store result score #revive_found test.temporary run function test:status/revive_pick with storage test: asset.consumable.$(id).effect.params
tag @a remove revive_target
return run scoreboard players get #revive_found test.temporary
