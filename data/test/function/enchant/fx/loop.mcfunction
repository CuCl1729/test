#> test:enchant/fx/loop
# fx_work.q を先頭から1件ずつ、確率(chance。無ければ必ず)を見て起こす
# @context 効果の相手
# @within
#   function test:enchant/fx/hurt
#   function test:enchant/fx/loop
#   function test:enchant/fx/run

execute unless data storage test: fx_work.q[0] run return 0
data modify storage test: fx_work.e set from storage test: fx_work.q[0]
data remove storage test: fx_work.q[0]
scoreboard players set #fx_roll test.temporary 0
scoreboard players set #fx_chance test.temporary 100
execute if data storage test: fx_work.e.chance store result score #fx_chance test.temporary run data get storage test: fx_work.e.chance
execute if data storage test: fx_work.e.chance store result score #fx_roll test.temporary run function test:rng/roll {key:"weapon_fx",min:1,max:100}
execute if score #fx_roll test.temporary <= #fx_chance test.temporary run function test:enchant/fx/one with storage test: fx_work.e
function test:enchant/fx/loop
