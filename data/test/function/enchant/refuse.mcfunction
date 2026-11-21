#> test:enchant/refuse
# 近くの人に出して、作業域を片付ける
# @input
#   macro {msg}
#       断る理由
# @within function test:enchant/craft
$tellraw @p[distance=..6] {text:"$(msg)",color:"red"}
data remove storage test: ench_work
