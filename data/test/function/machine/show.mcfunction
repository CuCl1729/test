#> test:machine/show
# 状態を表示する: 搬出口に入りきらないものがあれば「搬出口がいっぱい」、
# 処理中なら「処理中 <進み>%」、始められない理由があれば「燃料切れ」「液体不足」「液体がいっぱい」、それ以外は「待機」
# @context 形の揃った機械のマーカー
# @within function test:machine/run

execute if data entity @s data.machine.pending[0] run return run function test:machine/status {label:"搬出口がいっぱい",color:"gold"}
execute if data entity @s data.machine.processing run return run function test:machine/show/progress
execute if data entity @s data.machine.job run return run function test:machine/show/progress
execute if score #machine_no_fuel test.temporary matches 1 run return run function test:machine/status {label:"燃料切れ",color:"gold"}
execute if score #machine_wait test.temporary matches 2 run return run function test:machine/status {label:"液体不足",color:"gold"}
execute if score #machine_wait test.temporary matches 3 run return run function test:machine/status {label:"液体がいっぱい",color:"gold"}
function test:machine/status {label:"待機",color:"gray"}
