#> test:machine/process/accepts_key
# 当てはまれば #machine_mat = 1(搬入口に加工の材料がある。test:machine/run/start が見る)
# @input
#   macro {machine, key}
#       機械のidと、材料のid
# @within function test:machine/process/accepts

$execute unless data storage test: asset.process_in.$(machine)."$(key)" run return 0
scoreboard players set #machine_mat test.temporary 1
return 1
