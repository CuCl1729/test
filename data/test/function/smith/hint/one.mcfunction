#> test:smith/hint/one
# @context 鍛冶台のマーカー(at 樽)
# @input
#   macro {id, a, b, need}
# @within function test:smith/hint/loop

$execute unless data storage test: smith.m{kind:"$(need)"} run return 0
$execute if data storage test: smith.cd.test.specials[{id:"$(id)"}] run return 0
scoreboard players set #sm_pair test.temporary 0
$execute if data storage test: smith.cd{test:$(a)} run scoreboard players set #sm_pair test.temporary 1
$execute if data storage test: smith.cd{test:$(b)} run scoreboard players set #sm_pair test.temporary 1
execute if score #sm_pair test.temporary matches 1 run tellraw @a[tag=station_user,limit=1] {storage:"test:",nbt:"smith.f.hint",interpret:true,color:"light_purple",italic:true}
