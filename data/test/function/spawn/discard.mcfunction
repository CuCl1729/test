#> test:spawn/discard
# 湧き場所を消すとき、そこから出た敵を報酬なしで消す(上に乗るHP表示も)。倒れる演出のあいだ拾われないよう、スコアと印も外す
# @context 消す敵
# @within
#   function test:altar/call
#   function test:altar/watch
#   function test:spawn/remove_if
execute on passengers run kill @s
scoreboard players reset @s
kill @s
data modify entity @s Tags set value []
