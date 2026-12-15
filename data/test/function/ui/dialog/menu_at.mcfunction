#> test:ui/dialog/menu_at
# asset.menu の i 番目を ui_work.press.m に写す(無ければ写さない)
# @input
#   macro {i}
#       ボタンの番号 − 1
# @within function test:ui/dialog/menu_pick

$data modify storage test: ui_work.press.m set from storage test: asset.menu[$(i)]
