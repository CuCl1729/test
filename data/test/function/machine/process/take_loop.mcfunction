#> test:machine/process/take_loop
# machine_work.need(材料 [{pred, n}])を、搬入口から順に取り出して machine_work.taken に足す
# @context 形の揃った機械のマーカー(実行位置は核の中心)
# @within
#   function test:machine/fluid/in
#   function test:machine/fluid/out
#   function test:machine/process/start
#   function test:machine/process/take_loop

execute unless data storage test: machine_work.need[0] run return 0
execute store result score #take_left test.temporary run data get storage test: machine_work.need[0].n
data modify storage test: machine_work.port_arg set from storage test: machine_work.need[0]
function test:machine/port/each {fn:"process/take_here"}
data remove storage test: machine_work.need[0]
function test:machine/process/take_loop
