#> test:enchant/src_key
# パルスの命中時のバフを、この発生源のぶんとして掛けるキー(buff_from.ench_src = "<p><番号>")を置く
# @context 場・ビームの発生源
# @input
#   macro {p, obj}
#       種類の頭文字 / obj: 番号の得点
# @within
#   function test:magic/beam/auto_tick
#   function test:magic/beam/tick
#   function test:magic/field/pulse_body
$data modify storage test: ench_hit.k set value {p:"$(p)",n:0}
$execute store result storage test: ench_hit.k.n int 1 run scoreboard players get @s $(obj)
function test:enchant/src_key_set with storage test: ench_hit.k
