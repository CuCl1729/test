#> test:machine/fluid/water
# 水が減っていて、搬入口の隣に水源があれば満タンにする
# @context 形の揃った機械のマーカー(実行位置は核の中心)
# @within function test:machine/fluid/tick

execute store result score #tank test.temporary run data get entity @s data.machine.tank.water
execute if score #tank test.temporary >= #tank_max test.temporary run return 0
data modify storage test: machine_work.port_arg set value {}
function test:machine/port/each {fn:"fluid/water_here"}
