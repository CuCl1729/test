#> test:machine/fluid/tick
# 機械の中の液体(data.machine.tank.<液体>。1 = セル1個分、上限は asset.config.machine_tank_max)の出し入れ。
# - 使う液体: 搬入口の入ったセルを1秒に1個空け、空のセルを出す。水だけは、搬入口の隣に水源があれば満タンになる
# - 作る液体: 搬入口の空のセルに1秒に1個詰めて出す
# 入れ物と中身は machine_work.fluids = asset.process_fluid.<機械> {in, out} の [{id, name, cell, pred}]
# @context 形の揃った機械のマーカー(実行位置は核の中心)
# @within function test:machine/run

execute store result score #tank_max test.temporary run data get storage test: asset.config.machine_tank_max
execute if data storage test: machine_work.fluids.in[{id:"water"}] run function test:machine/fluid/water
data modify storage test: machine_work.fluid_queue set from storage test: machine_work.fluids.in
function test:machine/fluid/in_loop
data modify storage test: machine_work.fluid_queue set from storage test: machine_work.fluids.out
function test:machine/fluid/out_loop
