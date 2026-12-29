#> test:machine/process/start
# この機械の加工(asset.process.<機械>)を上から順に見て、材料と液体の揃った最初の1つを始める。
# 材料は搬入口から取り出し、終わるまで data.machine.job.items に持つ(壊したら落とす)。燃料は筐体の消費量ぶん使う。
# 始められないときは #machine_wait = 2(液体が足りない)/ 3(出る液体の入る所が無い)
# @context 原石の入っていない、処理していない機械のマーカー
# @within function test:machine/run/start

data modify storage test: machine_work.recipes set value []
function test:machine/process/load with storage test: machine_work.def
scoreboard players set #proc_ok test.temporary 0
function test:machine/process/pick_loop
execute unless score #proc_ok test.temporary matches 1 run return 0
scoreboard players set #machine_wait test.temporary 0
execute if score @s test.machine.fuel < #machine_fuel_use test.temporary run return run scoreboard players set #machine_no_fuel test.temporary 1
scoreboard players operation @s test.machine.fuel -= #machine_fuel_use test.temporary

data modify storage test: machine_work.taken set value []
data modify storage test: machine_work.need set from storage test: machine_work.recipes[0].in
function test:machine/process/take_loop
execute if data storage test: machine_work.recipes[0].fluid run function test:machine/fluid/use with storage test: machine_work.recipes[0].fluid
data modify entity @s data.machine.job set from storage test: machine_work.recipes[0]
data modify entity @s data.machine.job.items set from storage test: machine_work.taken
scoreboard players set @s test.machine.progress 0
