#> test:research/try_done
# @context プレイヤー
# @input
#   macro {name}
#       研究した研究の名前
# @within function test:research/try

$data modify storage test: ui_work.notice set value [{text:"研究した: ",color:"gold"},{text:"$(name)",color:"aqua"}]
