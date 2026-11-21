#> test:battle/action/item_list
# 持っている消耗品を asset.consumable_ids の順に数え、data.turn.item_slot に {id, count} で並べる
# (最大26件。トロッコのスロット0〜25、チャットの番号1〜26に対応)。持っている種類の数を返す
# @context プレイヤー
# @within
#   function test:battle/action/item
#   function test:battle/ui/item_hover_summon

data modify entity @n[tag=battle_marker,distance=..64] data.turn.item_slot set value []
data modify storage test: registry_work.item_queue set value []
data modify storage test: registry_work.item_queue set from storage test: asset.consumable_ids
scoreboard players set #item_slot test.temporary 0
function test:battle/action/item_list_loop
return run scoreboard players get #item_slot test.temporary
