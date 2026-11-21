#> test:item/weapon/lore/section_rune
# ルーンのアイテムの説明文に、今の定義(asset.rune.<id>.status)の能力を並べる
# @input
#   macro {rune}
#       ルーンのid
# @within function test:item/weapon/lore/render

function test:item/weapon/lore/header {title:"能力"}
data modify storage test: lore_work.sub_queue set value []
$data modify storage test: lore_work.sub_queue set from storage test: asset.rune.$(rune).status
function test:item/weapon/lore/substatus_loop
