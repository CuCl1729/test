#> test:machine/run/time
# いまの処理にかかる秒数を #machine_time に入れる(原石は機械の time、加工はその行の time)
# @context 処理中の機械のマーカー
# @within
#   function test:machine/run/progress
#   function test:machine/show/progress

execute store result score #machine_time test.temporary run data get storage test: machine_work.def.time
execute if data entity @s data.machine.job store result score #machine_time test.temporary run data get entity @s data.machine.job.time
