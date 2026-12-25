#> test:job/skill/passive/stat_scale
# 受け身のステータス from の rate%(整数、切り捨て)ぶん、受け身のステータス to を上げる(バフ・他変換前の素の受け身値から1段だけ加算)
# 同じ (from, to) や複数ルールを何度呼んでもすべて加算される。他のユニークスキルや将来の複合定義からもそのまま呼べる
# @context プレイヤー(oh_my_dat はその人を指している)
# @input
#   macro {from, to, rate}
#       from: 参照元ステータス名 / to: 加算先ステータス名 / rate: 割合(整数%、例: 10 = 10%, 100 = 100%)
# @within
#   function test:job/recalc_bonus/trait
#   function test:job/recalc_bonus/trait_effect
$data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.scales append value {from:"$(from)",to:"$(to)",rate:$(rate)}
tag @s add job_stat_scale
