#> test:machine/fluid/in_loop
# 使う液体(machine_work.fluid_queue)を1種類ずつ、入ったセルから機械に移す
# @context 形の揃った機械のマーカー(実行位置は核の中心)
# @within
#   function test:machine/fluid/in_loop
#   function test:machine/fluid/tick

execute unless data storage test: machine_work.fluid_queue[0] run return 0
function test:machine/fluid/in with storage test: machine_work.fluid_queue[0]
data remove storage test: machine_work.fluid_queue[0]
function test:machine/fluid/in_loop
