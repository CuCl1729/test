#> test:machine/fluid/add
# @context 形の揃った機械のマーカー(実行位置は核の中心)
# @input
#   macro {id, n}
#       液体と、足す量
# @within function test:machine/process/finish

$execute store result score #tank test.temporary run data get entity @s data.machine.tank.$(id)
$execute store result entity @s data.machine.tank.$(id) int 1 run scoreboard players add #tank test.temporary $(n)
