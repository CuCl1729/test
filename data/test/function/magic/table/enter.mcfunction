#> test:magic/table/enter
# 樽の画面だったころの名残を片付ける。組み立て中の要素(data.crafter_ui)を消し、名前の枠(23)に残っている物(本と羽根ペン)は樽の上に落とす
# @context 魔法台のマーカー(test:station/enter_mode から。UIアイテムは消した後、実行位置は樽)
# @within function test:station/**

data remove entity @s data.crafter_ui
execute if data block ~ ~ ~ Items[{Slot:23b}] run function test:magic/table/spill
