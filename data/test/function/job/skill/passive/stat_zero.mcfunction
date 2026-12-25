#> test:job/skill/passive/stat_zero
# 受け身のステータス stat の実効値を0に止める(装備・職業・バフで増えても0)。stat_scale の参照元は0にする前の値を読む
# @context プレイヤー
# @input
#   macro {stat}
#       0にするステータス名
# @within
#   function test:job/recalc_bonus/trait
#   function test:job/recalc_bonus/trait_effect
$tag @s add job_zero.$(stat)
