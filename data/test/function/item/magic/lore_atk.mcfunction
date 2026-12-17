#> test:item/magic/lore_atk
# 威力上昇の行の頭「<要素の名前>:」を足す。名前は威力上昇の種類(data.magic.atk_id)の登録から
# @input
#   macro {atk_id}
#       威力上昇の要素id
# @within function test:item/magic/set_lore
$data modify storage test: registry_work.lore_atk.label set from storage test: asset.magic.effects[{id:"$(atk_id)"}].label
function test:item/magic/lore_atk_line with storage test: registry_work.lore_atk
