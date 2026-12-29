#> test:machine/run/progress
# 1秒ごとに筐体の処理速度(#machine_speed、%)ぶん進め(test.machine.progress は ×100)、
# 処理の秒数(test:machine/run/time)× 100 に達したら結果を出す
# @context 処理中の機械のマーカー
# @within function test:machine/run

scoreboard players operation @s test.machine.progress += #machine_speed test.temporary
function test:machine/run/time
scoreboard players operation #machine_time test.temporary *= #100 test.constant
execute if score @s test.machine.progress >= #machine_time test.temporary run function test:machine/run/finish
