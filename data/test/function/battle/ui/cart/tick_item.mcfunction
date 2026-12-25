#> test:battle/ui/cart/tick_item
# 取られたスロットの消耗品を、取ったプレイヤーが使う
# (スロット番号は data.turn.item_slot の位置。test:battle/ui/hover/item_summon が並べた順)
# @context アイテムのトロッコ本体(test:tickから毎tick、at @s)
# @within function test:tick

function test:battle/ui/cart/tick {screen:"item",action:"item/pick",at:-1,confirm:""}
