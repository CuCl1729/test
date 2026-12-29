#> test:machine/process/take_here
# 実行位置 = 搬入口。当てはまるアイテムを、あと #take_left 個になるまで取り出す
# @input
#   macro {pred}
#       アイテムの条件(ほかのキーも渡ってくるが使わない)
# @within function test:machine/port/each_at

$execute if score #take_left test.temporary matches 1.. if items block ~ ~ ~ container.0 $(pred) run function test:machine/process/take_slot {slot:0}
$execute if score #take_left test.temporary matches 1.. if items block ~ ~ ~ container.1 $(pred) run function test:machine/process/take_slot {slot:1}
$execute if score #take_left test.temporary matches 1.. if items block ~ ~ ~ container.2 $(pred) run function test:machine/process/take_slot {slot:2}
$execute if score #take_left test.temporary matches 1.. if items block ~ ~ ~ container.3 $(pred) run function test:machine/process/take_slot {slot:3}
$execute if score #take_left test.temporary matches 1.. if items block ~ ~ ~ container.4 $(pred) run function test:machine/process/take_slot {slot:4}
$execute if score #take_left test.temporary matches 1.. if items block ~ ~ ~ container.5 $(pred) run function test:machine/process/take_slot {slot:5}
$execute if score #take_left test.temporary matches 1.. if items block ~ ~ ~ container.6 $(pred) run function test:machine/process/take_slot {slot:6}
$execute if score #take_left test.temporary matches 1.. if items block ~ ~ ~ container.7 $(pred) run function test:machine/process/take_slot {slot:7}
$execute if score #take_left test.temporary matches 1.. if items block ~ ~ ~ container.8 $(pred) run function test:machine/process/take_slot {slot:8}
