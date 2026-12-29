#> test:enchant/craft/cost_check
# at 樽。
# @input
#   macro {asset, config}
#   macro {enchant_material_count, enchant_material, enchant_xp_levels}
# @within function test:enchant/craft
$scoreboard players set #en_need test.temporary $(enchant_material_count)
scoreboard players set #en_have test.temporary 0
$execute if data block ~ ~ ~ Items[{Slot:10b,components:{"minecraft:custom_data":{test:{material:{kind:"$(enchant_material)"}}}}}] store result score #en_have test.temporary run data get block ~ ~ ~ Items[{Slot:10b}].count
$execute if score #en_have test.temporary < #en_need test.temporary run tellraw @a[tag=station_user,limit=1] [{text:"足りない: ",color:"red"},{storage:"test:",nbt:"asset.material.$(enchant_material).name",interpret:true,color:"red"},{text:" x$(enchant_material_count)",color:"red"}]
execute if score #en_have test.temporary < #en_need test.temporary run return 0
execute if entity @a[tag=station_user,limit=1,gamemode=creative] run return 1
$scoreboard players set #en_lv_need test.temporary $(enchant_xp_levels)
scoreboard players set #en_lv_have test.temporary 0
execute store result score #en_lv_have test.temporary run xp query @a[tag=station_user,limit=1] levels
$execute if score #en_lv_have test.temporary < #en_lv_need test.temporary run tellraw @a[tag=station_user,limit=1] {text:"足りない: 経験値 Lv$(enchant_xp_levels)",color:"red"}
execute if score #en_lv_have test.temporary < #en_lv_need test.temporary run return 0
return 1
