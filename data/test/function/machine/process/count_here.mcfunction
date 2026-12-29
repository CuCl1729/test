#> test:machine/process/count_here
# 実行位置 = 搬入口。当てはまるアイテムの数を #proc_have に足す
# @input
#   macro {pred}
#       アイテムの条件(ほかのキーも渡ってくるが使わない)
# @within function test:machine/port/each_at

$execute store result score #proc_c test.temporary run execute if items block ~ ~ ~ container.* $(pred)
scoreboard players operation #proc_have test.temporary += #proc_c test.temporary
