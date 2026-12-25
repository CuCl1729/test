#> test:battle/enemy_ai/gimmick/bite
# 自動生成: tools/datasheet/generate.ps1。直接編集しない(スプレッドシートを直して再生成する)
# 噛みつき: 乱数で選んだ1人にその属性で攻撃力 × power% の攻撃(会心なし)。当たった相手に buff を stacks 段付ける。「敵の技」タブの行
# @context 手番の敵
# @input
#   macro {element, power, buff, stacks}
#       属性・威力(攻撃力の何%)・付けるバフ・段数
# @public

# damage/ の中で装備の効果が buff_work.pending を使うことがあるので、付けるものは別の場所に置く
$data modify storage test: enemy_ai_work.hit_buff set value [{id:"$(buff)",stacks:$(stacks)}]
function test:buff/from/live
$function test:battle/enemy_ai/part/strike {element:"$(element)",power:$(power),target:"one",label:"噛みつき",fn:"strike_buff_hit"}
function test:buff/from/end

function test:battle/turn_end
