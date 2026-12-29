#> test:machine/process/have_loop
# machine_work.need(材料 [{pred, n}])の1つでも、全部の搬入口を合わせて足りなければ #proc_ok = 0
# @context 形の揃った機械のマーカー(実行位置は核の中心)
# @within
#   function test:machine/process/check
#   function test:machine/process/have_loop

execute unless data storage test: machine_work.need[0] run return 0
scoreboard players set #proc_have test.temporary 0
data modify storage test: machine_work.port_arg set from storage test: machine_work.need[0]
function test:machine/port/each {fn:"process/count_here"}
execute store result score #proc_need test.temporary run data get storage test: machine_work.need[0].n
execute if score #proc_have test.temporary < #proc_need test.temporary run return run scoreboard players set #proc_ok test.temporary 0
data remove storage test: machine_work.need[0]
function test:machine/process/have_loop
