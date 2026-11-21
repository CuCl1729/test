#> test:talk/end
# 会話を終える(押されても進まないように状態を消す)
# @context プレイヤー
# @within
#   function test:talk/finish
#   function test:talk/not_ready
#   function test:talk/press_go
#   function test:talk/range_check

tag @s remove talking
tag @s remove talk_skipping
data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.talk
