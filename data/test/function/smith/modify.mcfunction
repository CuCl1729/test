#> test:smith/modify
# 改造モードのボタンが取られたとき。スロット9の武器を、スロット10の素材1個で改造する。
# 素材の行の改造(asset.material.<id>.modify)が element なら属性を変え、reroll ならサブステの伸び方を振り直し、
# 種類が特殊の素材ならその効果を足す(もう持っていればレベルが上がる)。何も変わらないときは何も払わずに断る
# @context 鍛冶台のマーカー(at 樽)
# @within function test:station/**
data remove storage test: smith
execute unless data block ~ ~ ~ Items[{Slot:9b}].components."minecraft:custom_data".base_status run return run function test:smith/refuse {msg:"武器を置いてください"}
execute unless data block ~ ~ ~ Items[{Slot:10b}].components."minecraft:custom_data".test.material.kind run return run function test:smith/refuse {msg:"素材を置いてください"}
data modify storage test: smith.a set from block ~ ~ ~ Items[{Slot:9b}]
data modify storage test: smith.m.kind set from block ~ ~ ~ Items[{Slot:10b}].components."minecraft:custom_data".test.material.kind
function test:smith/read {key:"a"}
scoreboard players set #sm_ok test.temporary 0
function test:smith/modify/by with storage test: smith.m
execute if score #sm_ok test.temporary matches 0 run return run data remove storage test: smith
function test:smith/write
data modify block ~ ~ ~ Items[{Slot:9b}] set from storage test: loot.item
data modify storage test: smith.fq set from storage test: asset.fusions
function test:smith/hint/loop
execute store result score #sm_n test.temporary run data get block ~ ~ ~ Items[{Slot:10b}].count
scoreboard players remove #sm_n test.temporary 1
# クリエイティブなら払わない(材料は置いたまま残る)
execute if entity @a[tag=station_user,limit=1,gamemode=creative] run scoreboard players add #sm_n test.temporary 1
execute if score #sm_n test.temporary matches ..0 run data remove block ~ ~ ~ Items[{Slot:10b}]
execute if score #sm_n test.temporary matches 1.. store result block ~ ~ ~ Items[{Slot:10b}].count int 1 run scoreboard players get #sm_n test.temporary
playsound minecraft:block.smithing_table.use block @a[distance=..8] ~ ~ ~ 1 1
data remove storage test: smith
