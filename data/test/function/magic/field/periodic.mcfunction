#> test:magic/field/periodic
# @s = 一定間隔の発生源になっている場(at @s。test:magic/field/tick から、間隔が来たとき)。
# 間隔を入れ直し、場の中心から次の段を起こす(回数を使い切ったら、場はそのまま残って止まる)
execute store result score @s test.periodic.timer run data get entity @s data.periodic.interval_ticks
function test:magic/periodic/fire
