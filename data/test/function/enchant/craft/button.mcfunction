#> test:enchant/craft/button
# 樽(at)のスロット26に、費用を説明文に書いたボタンを置き直す。
# @input
#   macro {enchant_xp_levels, enchant_material, enchant_material_count}
# @within
#   function test:enchant/craft
#   function test:enchant/enter
data remove block ~ ~ ~ Items[{Slot:26b}]
$data modify storage test: ench_btn set value {lv:$(enchant_xp_levels),count:$(enchant_material_count),name:"?"}
$data modify storage test: ench_btn.name set from storage test: asset.material.$(enchant_material).name
function test:enchant/craft/button_put with storage test: ench_btn
data remove storage test: ench_btn
