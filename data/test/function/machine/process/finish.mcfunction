#> test:machine/process/finish
# 加工(data.machine.job)の結果を出す: 必ず出るもの(out)、確率で出るもの(by。rng のキー process_by)、液体(fluid_out)
# @context 加工の終わった機械のマーカー
# @within function test:machine/run/finish

data modify storage test: machine_work.job set from entity @s data.machine.job
function test:machine/process/out_loop
scoreboard players set #ore_rare1 test.temporary 0
scoreboard players set #ore_stage test.temporary 0
data modify storage test: machine_work.by set value []
data modify storage test: machine_work.by set from storage test: machine_work.job.by
data modify storage test: machine_work.by_arg set value {key:"process_by"}
function test:machine/by/loop
execute if data storage test: machine_work.job.fluid_out run function test:machine/fluid/add with storage test: machine_work.job.fluid_out
data remove entity @s data.machine.job
scoreboard players set @s test.machine.progress 0
