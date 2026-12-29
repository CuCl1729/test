#> test:machine/port/each_loop
# machine_work.port_queue の位置を1つずつ
# @context 形の揃った機械のマーカー(実行位置は核の中心)
# @within
#   function test:machine/port/each
#   function test:machine/port/each_loop

execute unless data storage test: machine_work.port_queue[0] run return 0
function test:machine/port/each_at with storage test: machine_work.port_queue[0]
data remove storage test: machine_work.port_queue[0]
function test:machine/port/each_loop
