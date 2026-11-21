#> test:research/try_missing
# @context プレイヤー
# @input
#   macro {missing}
#       最初に足りなかったもの
# @within function test:research/try

$tellraw @s {text:"足りない: $(missing)",color:"red"}
