#> test:machine/fluid/in
# @context 形の揃った機械のマーカー(実行位置は核の中心)
# @input
#   macro {id, pred}
#       液体と、その入ったセルの条件(ほかのキーも渡ってくるが使わない)
# @within function test:machine/fluid/in_loop

$execute store result score #tank test.temporary run data get entity @s data.machine.tank.$(id)
execute if score #tank test.temporary >= #tank_max test.temporary run return 0
data modify storage test: machine_work.need set value [{n:1}]
data modify storage test: machine_work.need[0].pred set from storage test: machine_work.fluid_queue[0].pred
function test:machine/process/take_loop
execute if score #take_left test.temporary matches 1.. run return 0
$execute store result entity @s data.machine.tank.$(id) int 1 run scoreboard players add #tank test.temporary 1
scoreboard players set #machine_give_count test.temporary 1
function test:machine/run/give_material {id:"cell_empty"}
