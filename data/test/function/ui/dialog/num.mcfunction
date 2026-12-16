#> test:ui/dialog/num
# 最後に控えたコマンド(storage test: ui_work.cmds[-1])を押したときに送る値(通し番号×1000+番号)を ui_work.btn.v に置く
# @context Dialog を開くプレイヤー
# @within
#   function test:ui/dialog/btn
#   function test:ui/dialog/cmd

execute store result score #ui_n test.temporary run data get storage test: ui_work.cmds
scoreboard players operation #ui_v test.temporary = @s test.ui.dialog.seq
scoreboard players operation #ui_v test.temporary *= #1000 test.constant
scoreboard players operation #ui_v test.temporary += #ui_n test.temporary
execute store result storage test: ui_work.btn.v int 1 run scoreboard players get #ui_v test.temporary
