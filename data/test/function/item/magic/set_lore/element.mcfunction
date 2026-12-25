#> test:item/magic/set_lore/element
# その属性の基礎ダメージ(data.magic.<id>.base)が実在する魔法アイテムにだけダメージ行を追加する
# @input
#   macro {id}
#       属性id
#   macro {label}
#       表示名
#   macro {color}
#       表示色
# @within function test:item/magic/set_lore/element_loop

$execute if data storage test: loot.item.components.minecraft:custom_data.test.data.magic.$(id).base run function test:item/magic/set_lore/value {path:"data.magic.$(id).base",text:"$(label)ダメージ:",color:"$(color)"}
