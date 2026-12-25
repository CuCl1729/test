#> test:enchant/craft
# スロット26のボタンが取られたとき(test:station/press)。
# スロット9の武器か魔法アイテムに、スロット10の素材とバニラの経験値レベルを払ってエンチャントを付ける。
# 1つのアイテムに1回だけ。付く数と種類はシートの重みで抽選し、同じものが出たらレベルが上がる(上限まで)。
# 足りないものがあれば何も払わずに断る
# @context エンチャント台のマーカー(at 樽)
# @within function test:station/**
function test:enchant/craft/button with storage test: asset.config
data remove storage test: ench_work
execute unless data block ~ ~ ~ Items[{Slot:9b}] run return 0
data modify storage test: ench_work.item set from block ~ ~ ~ Items[{Slot:9b}]
data modify storage test: ench_work.target set value ""
execute if data storage test: ench_work.item.components."minecraft:custom_data".base_status run data modify storage test: ench_work.target set value "weapon"
execute if data storage test: ench_work.item.components."minecraft:custom_data".test{magic:1b} run data modify storage test: ench_work.target set value "magic"
execute if data storage test: ench_work{target:""} run return run function test:enchant/craft/refuse {msg:"エンチャントできない"}
execute if data storage test: ench_work.item.components."minecraft:custom_data".test.enchants run return run function test:enchant/craft/refuse {msg:"エンチャント済み"}

execute store result score #en_ok test.temporary run function test:enchant/craft/cost_check with storage test: asset.config
execute if score #en_ok test.temporary matches 0 run return run data remove storage test: ench_work

function test:enchant/craft/roll
function test:enchant/compute
execute if data storage test: ench_work{target:"weapon"} run function test:enchant/craft/apply_weapon
execute if data storage test: ench_work{target:"magic"} run function test:enchant/craft/apply_magic
data modify block ~ ~ ~ Items[{Slot:9b}] set from storage test: loot.item
function test:enchant/craft/pay with storage test: asset.config
playsound minecraft:block.enchantment_table.use block @a[distance=..8] ~ ~ ~ 1 1
data remove storage test: ench_work
