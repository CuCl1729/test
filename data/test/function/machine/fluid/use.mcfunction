#> test:machine/fluid/use
# @context 形の揃った機械のマーカー(実行位置は核の中心)
# @input
#   macro {id, n}
#       液体と、使う量
# @within
#   function test:machine/process/start
#   function test:machine/run/start

$execute store result score #tank test.temporary run data get entity @s data.machine.tank.$(id)
$execute store result entity @s data.machine.tank.$(id) int 1 run scoreboard players remove #tank test.temporary $(n)
