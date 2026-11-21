#> test:mine/place_vein_template
# アマスタの位置を角にして置く。保存するときに鉱石以外をストラクチャーヴォイドにしておけば、通路は上書きしない
# @context 鉱脈のアマスタ(at @s)
# @input
#   macro {structure}
#       鉱脈の形の構造物(ほかのキーも渡ってくるが使わない)
# @within function test:mine/place_vein

$place template $(structure) ~ ~ ~
