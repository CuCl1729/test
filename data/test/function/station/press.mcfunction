#> test:station/press
# スロット26の作るボタンが取られたので、
# モードの craft を呼び、ボタンを置き直す
# @context ボタン型のモードのステーション(実行位置は樽)
# @within function test:station/tick

function test:station/run/craft with entity @s data.station
# 作る関数が名前と費用の付いたボタンを置き直していれば、そのまま残す
execute unless items block ~ ~ ~ container.26 lime_stained_glass_pane run data modify block ~ ~ ~ Items[{Slot:26}] merge value {id:"lime_stained_glass_pane",components:{custom_data:{test:{button:1b}}}}
