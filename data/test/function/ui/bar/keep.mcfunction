#> test:ui/bar/keep
# 文字に固めたメッセージ(0 -64 0 の箱の 26 番の名前)を storage test: bar_msg.p<pid> に置く
# @input
#   macro {pid}
#       見せるプレイヤーの test.pid
# @within function test:ui/bar/say
$execute in minecraft:overworld run data modify storage test: bar_msg.p$(pid) set from block 0 -64 0 Items[{Slot:26b}].components."minecraft:custom_name"
