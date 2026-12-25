#> test:battle/enemy_ai/gimmick/squeeze
# 締めつけ: 乱数で選んだ1人にその属性で攻撃力 × power% の攻撃(会心なし)
# @context 手番の敵
# @input
#   macro {element, power}
#       属性・威力(攻撃力の何%)
# @within function test:battle/enemy_ai/roll/act_gimmick

$function test:battle/enemy_ai/part/strike {element:"$(element)",power:$(power),target:"one",label:"締めつけ",fn:"magic_hit"}

function test:battle/turn_end
