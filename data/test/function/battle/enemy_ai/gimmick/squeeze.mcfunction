#> test:battle/enemy_ai/gimmick/squeeze
# 自動生成: tools/datasheet/generate.ps1。直接編集しない(スプレッドシートを直して再生成する)
# 締めつけ: 乱数で選んだ1人にその属性で攻撃力 × power% の攻撃(会心なし)。「敵の技」タブの行
# @context 手番の敵
# @input
#   macro {element, power}
#       属性・威力(攻撃力の何%)
# @public

$function test:battle/enemy_ai/part/strike {element:"$(element)",power:$(power),target:"one",label:"締めつけ",fn:"magic_hit"}

function test:battle/turn_end
