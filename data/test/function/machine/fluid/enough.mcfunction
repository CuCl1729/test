#> test:machine/fluid/enough
# 機械の中の液体が足りなければ #proc_ok = 0、#machine_wait = 2
# @context 形の揃った機械のマーカー(実行位置は核の中心)
# @input
#   macro {id, n}
#       液体と、使う量
# @within
#   function test:machine/process/check
#   function test:machine/run/start

$execute store result score #tank test.temporary run data get entity @s data.machine.tank.$(id)
$execute if score #tank test.temporary matches $(n).. run return 1
scoreboard players set #proc_ok test.temporary 0
scoreboard players set #machine_wait test.temporary 2
