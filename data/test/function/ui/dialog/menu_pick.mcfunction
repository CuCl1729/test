#> test:ui/dialog/menu_pick
# メニューの n 番目のボタン(#ui_v test.temporary = n)の関数(asset.menu[n-1].fn、「メニュー」タブの「関数」)を呼ぶ
# @context メニューのボタンを押したプレイヤー
# @within function test:ui/dialog/press

execute store result storage test: ui_work.press.i int 1 run scoreboard players remove #ui_v test.temporary 1
data remove storage test: ui_work.press.m
function test:ui/dialog/menu_at with storage test: ui_work.press
execute unless data storage test: ui_work.press.m run return fail
return run function test:ui/dialog/menu_run with storage test: ui_work.press.m
