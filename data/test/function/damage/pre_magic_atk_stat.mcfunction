#> test:damage/pre_magic_atk_stat
# 威力上昇の種類から、見るステータスを magic_atk_work.stat に入れる
# @input
#   macro {atk_id}
#       威力上昇の要素id
# @within function test:damage/pre_magic_atk
$data modify storage test: magic_atk_work.stat set from storage test: asset.magic.effects[{id:"$(atk_id)"}].stat
