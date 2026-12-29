#> test:machine/fluid/text_one
# 量を #tank と machine_work.fluid_queue[0].n に入れる
# @context 形の揃った機械のマーカー(実行位置は核の中心)
# @input
#   macro {id}
#       液体(ほかのキーも渡ってくるが使わない)
# @within function test:machine/fluid/text_loop

$execute store result score #tank test.temporary store result storage test: machine_work.fluid_queue[0].n int 1 run data get entity @s data.machine.tank.$(id)
