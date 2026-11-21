#> test:buff/eval/signed
# 内部専用エントリ。符号付き係数、行キャップなし、0クランプなしで共通本体を呼ぶ(layersが利用)
# @within
#   function test:buff/layers/emit_one
#   function test:buff/layers/sum
#   function test:status/compose
#   function test:status/gear/one
scoreboard players set #be_signed test.buff.work 1
function test:buff/eval/run
