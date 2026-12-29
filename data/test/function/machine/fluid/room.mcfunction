#> test:machine/fluid/room
# 出る液体が機械の中に入りきらなければ #proc_ok = 0、#machine_wait = 3
# @context 形の揃った機械のマーカー(実行位置は核の中心)
# @input
#   macro {id, n}
#       液体と、出る量
# @within function test:machine/process/check

$execute store result score #tank test.temporary run data get entity @s data.machine.tank.$(id)
$scoreboard players add #tank test.temporary $(n)
execute if score #tank test.temporary <= #tank_max test.temporary run return 1
scoreboard players set #proc_ok test.temporary 0
scoreboard players set #machine_wait test.temporary 3
