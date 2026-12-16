#> test:equip/drop/rare
# storage test: loot.rare を3〜5に決める。1〜100 を引き、上から p5% が5、その下の p4% が4、残りが3。
# p5 = min((レベル−1)×equip_rare5_per_level, equip_rare5_max)、p4 = min(equip_rare4_base + (レベル−1)×equip_rare4_per_level, equip_rare45_max − p5)
# @within function test:equip/drop/give
execute store result score #rare_lv test.temporary run data get storage test: battle.temporary.level
execute unless score #rare_lv test.temporary matches 1.. run scoreboard players set #rare_lv test.temporary 1
scoreboard players remove #rare_lv test.temporary 1

execute store result score #rare5 test.temporary run data get storage test: asset.config.equip_rare5_per_level
scoreboard players operation #rare5 test.temporary *= #rare_lv test.temporary
execute store result score #rare_max test.temporary run data get storage test: asset.config.equip_rare5_max
scoreboard players operation #rare5 test.temporary < #rare_max test.temporary

execute store result score #rare4 test.temporary run data get storage test: asset.config.equip_rare4_per_level
scoreboard players operation #rare4 test.temporary *= #rare_lv test.temporary
execute store result score #rare_max test.temporary run data get storage test: asset.config.equip_rare4_base
scoreboard players operation #rare4 test.temporary += #rare_max test.temporary
execute store result score #rare_max test.temporary run data get storage test: asset.config.equip_rare45_max
scoreboard players operation #rare_max test.temporary -= #rare5 test.temporary
scoreboard players operation #rare4 test.temporary < #rare_max test.temporary

execute store result score #rare_r test.temporary run function test:rng/roll {key:"equip_drop_rare",min:1,max:100}
data modify storage test: loot.rare set value 3
scoreboard players set #rare_t test.temporary 100
scoreboard players operation #rare_t test.temporary -= #rare5 test.temporary
scoreboard players operation #rare_t test.temporary -= #rare4 test.temporary
execute if score #rare_r test.temporary > #rare_t test.temporary run data modify storage test: loot.rare set value 4
scoreboard players operation #rare_t test.temporary += #rare4 test.temporary
execute if score #rare_r test.temporary > #rare_t test.temporary run data modify storage test: loot.rare set value 5
