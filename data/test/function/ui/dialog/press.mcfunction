#> test:ui/dialog/press
# プレイヤー用の Dialog のボタン(/trigger test.ui.dialog)を押した人の分を実行する
# 1〜999 はメニュー(data/test/dialog/menu.json)の n 番目のボタンで、asset.menu[n-1].fn を呼ぶ。1000 以上は「通し番号×1000+番号」で、通し番号が今の画面と違えば何もしない
# @context /trigger test.ui.dialog を押したプレイヤー(test:tick から)
# @within function test:tick

scoreboard players operation #ui_v test.temporary = @s test.ui.dialog
scoreboard players set @s test.ui.dialog 0
scoreboard players enable @s test.ui.dialog
execute if score #ui_v test.temporary matches ..999 run return run function test:ui/dialog/menu_pick

scoreboard players operation #ui_n test.temporary = #ui_v test.temporary
scoreboard players operation #ui_n test.temporary %= #1000 test.constant
scoreboard players operation #ui_v test.temporary /= #1000 test.constant
execute unless score #ui_v test.temporary = @s test.ui.dialog.seq run return fail

function #oh_my_dat:please
execute store result storage test: ui_work.press.i int 1 run scoreboard players remove #ui_n test.temporary 1
return run function test:ui/dialog/press_pick with storage test: ui_work.press
