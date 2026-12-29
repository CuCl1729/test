#> test:asset/weapon/sword/apply
# @input
#   macro {material}
#       wooden_sword | iron_sword | diamond_sword
# @within
#   function test:craft/weapon/forge/recipe/bone
#   function test:craft/weapon/forge/recipe/copper_ingot
#   function test:craft/weapon/forge/recipe/iron_ingot
#   function test:craft/weapon/forge/recipe/mana_crystal
#   function test:craft/weapon/forge/recipe/serpent_steel
#   function test:craft/weapon/forge/recipe/steel
#   function test:craft/weapon/forge/recipe/stick
#   function test:debug/give_test_weapon

data remove storage test: loot.item
# 武器のサブステータスは耐性を含まない0..9から引く(test:loot/roll_substatus_type)
data modify storage test: loot.substatus_max set from storage test: loot.table.substatus_weapon_max

$data modify storage test: loot.item.id set from storage test: asset.$(material).item
$data modify storage test: loot.item.components set from storage test: asset.$(material).components
# 武器は1個ずつ(木の棒のように重なるアイテムが元でも)
data modify storage test: loot.item.components."minecraft:max_stack_size" set value 1

execute unless data storage test: loot.item.components."minecraft:custom_data".substatus run data modify storage test: loot.item.components."minecraft:custom_data".substatus set value []

execute if data storage test: {loot:{rare:3}} store result score #loot test.substatus run function test:rng/roll {key:"substatus_count",min:1,max:2}
execute if data storage test: {loot:{rare:4}} store result score #loot test.substatus run function test:rng/roll {key:"substatus_count",min:2,max:3}
execute if data storage test: {loot:{rare:5}} store result score #loot test.substatus run function test:rng/roll {key:"substatus_count",min:3,max:4}

execute store result storage test: loot.substatus int 1 run function test:loot/roll_substatus_type

execute if data storage test: {loot:{rare:3}} run data modify storage test: loot.item.components."minecraft:custom_name"[0].color set value dark_aqua
execute if data storage test: {loot:{rare:4}} run data modify storage test: loot.item.components."minecraft:custom_name"[0].color set value dark_purple
execute if data storage test: {loot:{rare:5}} run data modify storage test: loot.item.components."minecraft:custom_name"[0].color set value gold
# レア度は名前の色のほかに数でも持つ(鍛冶台の合成で高い方を取るため)
# 元の宣言の id(今後の版の移し替えで作り直すときに使う)
$data modify storage test: loot.item.components."minecraft:custom_data".test.weapon_id set value "$(material)"
execute if data storage test: loot.rare run data modify storage test: loot.item.components."minecraft:custom_data".rare set from storage test: loot.rare

scoreboard players set #level test.status.level 0

function test:loot/set_substatus with storage test: loot
function test:asset/weapon/