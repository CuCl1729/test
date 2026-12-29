#> test:aspect/break/craft
# 分解台: スロット9〜17のアイテムを相にして、ボタンを押した人に足す。分解できないものは置いたまま残る。
# クリエイティブの人が押したときは、アイテムを減らさない
# @context 分解台のマーカー(at 樽。押した人は tag=station_user)
# @within function test:station/**

function test:aspect/break/button
execute unless entity @a[tag=station_user] run return 0
data modify storage test: craft_work.cells set value {c0:"",c1:"",c2:"",c3:"",c4:"",c5:"",c6:"",c7:"",c8:""}
scoreboard players reset #asp_gain
scoreboard players set #asp_any test.temporary 0
function test:aspect/break/slot {slot:9,i:0}
function test:aspect/break/slot {slot:10,i:1}
function test:aspect/break/slot {slot:11,i:2}
function test:aspect/break/slot {slot:12,i:3}
function test:aspect/break/slot {slot:13,i:4}
function test:aspect/break/slot {slot:14,i:5}
function test:aspect/break/slot {slot:15,i:6}
function test:aspect/break/slot {slot:16,i:7}
function test:aspect/break/slot {slot:17,i:8}
execute if score #asp_any test.temporary matches 0 run return run tellraw @a[tag=station_user] {text:"分解できるものが無い",color:"gray"}

data modify storage test: aspect_work.text set value [{text:"分解した: ",color:"gold"}]
data modify storage test: aspect_work.q set from storage test: asset.aspects
execute as @a[tag=station_user,limit=1] run function test:aspect/break/gain_loop
tellraw @a[tag=station_user] {nbt:"aspect_work.text[]",storage:"test:",interpret:true,separator:""}
playsound minecraft:block.grindstone.use block @a[distance=..8] ~ ~ ~ 1 1.2
