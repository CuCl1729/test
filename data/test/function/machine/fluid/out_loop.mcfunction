#> test:machine/fluid/out_loop
# 作る液体(machine_work.fluid_queue)を1種類ずつ、機械から空のセルに移す
# @context 形の揃った機械のマーカー(実行位置は核の中心)
# @within
#   function test:machine/fluid/out_loop
#   function test:machine/fluid/tick

execute unless data storage test: machine_work.fluid_queue[0] run return 0
function test:machine/fluid/out with storage test: machine_work.fluid_queue[0]
data remove storage test: machine_work.fluid_queue[0]
function test:machine/fluid/out_loop
