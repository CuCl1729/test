#> test:machine/process/take_slot
# 実行位置 = 搬入口。このスロットから #take_left 個まで取り出し、machine_work.taken に足す
# @input
#   macro {slot}
#       取り出すスロット
# @within function test:machine/process/take_here

$data modify storage test: machine_work.took set from block ~ ~ ~ Items[{Slot:$(slot)b}]
data remove storage test: machine_work.took.Slot
execute store result score #take_c test.temporary run data get storage test: machine_work.took.count
scoreboard players operation #take_k test.temporary = #take_c test.temporary
execute if score #take_k test.temporary > #take_left test.temporary run scoreboard players operation #take_k test.temporary = #take_left test.temporary
execute store result storage test: machine_work.took.count int 1 run scoreboard players get #take_k test.temporary
data modify storage test: machine_work.taken append from storage test: machine_work.took
scoreboard players operation #take_left test.temporary -= #take_k test.temporary
scoreboard players operation #take_c test.temporary -= #take_k test.temporary
$execute if score #take_c test.temporary matches ..0 run return run data remove block ~ ~ ~ Items[{Slot:$(slot)b}]
$execute store result block ~ ~ ~ Items[{Slot:$(slot)b}].count int 1 run scoreboard players get #take_c test.temporary
