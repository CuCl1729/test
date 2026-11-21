#> test:craft/custom/return_slot
# 結果の枠にあるもの(craft_work.now)を樽から消し、近くのプレイヤーの足元に渡す。
# プレイヤーが置いたもの、または結果を一部だけ取ったときの残り(残りも取ったものとして扱う)
# @context マーカー(実行位置は樽)
# @within
#   function test:craft/custom/check_show
#   function test:craft/custom/main
#   function test:craft/custom/taken

data modify storage test: loot.item set from storage test: craft_work.now
data remove block ~ ~ ~ Items[{Slot:16b}]
execute positioned ~ ~1 ~ run function test:item/drop_at
data modify storage test: craft_work.now set value {}
