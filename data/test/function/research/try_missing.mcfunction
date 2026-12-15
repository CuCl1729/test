#> test:research/try_missing
# @context プレイヤー
# @input
#   macro {missing}
#       最初に足りなかったもの
# @within function test:research/try

$data modify storage test: ui_work.notice set value {text:"足りない: $(missing)",color:"red"}
