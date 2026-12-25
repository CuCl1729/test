#> test:magic/field/member/stay_check
# 覚えている内容はそのまま次のパルスへ持ち越し(keep)、自然に切れていたバフだけ
# 同じ段数で掛け直す。覚えている段数は増やさないので、中に居続けても段数は増えない
# @context まだ場の中に居る者
# @input
#   macro {e}
#       通し番号
# @within function test:magic/field/member/enter_check
$data modify storage test: field_work.stay set from storage test: field_work.members[{e:$(e)}]
data modify storage test: field_work.keep append from storage test: field_work.stay

data modify storage test: field_work.renew set value []
data modify storage test: field_work.renew set from storage test: field_work.stay.buff
function test:magic/field/member/renew_loop
# エンチャントの効果だけで覚えている相手(場のバフはまだ無い)には、入ったときと同じく場のバフを試す
execute if data storage test: field_work.stay.buff[0] run return 0
execute unless data storage test: field_work.pending[0] run return 0
data modify storage test: field_work.granted set value []
data modify storage test: field_work.apply_queue set from storage test: field_work.pending
function test:magic/field/member/apply_loop
data modify storage test: field_work.keep[-1].buff set from storage test: field_work.granted
