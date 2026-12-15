#> test:ui/dialog/menu_run
# メニューのボタンの関数を呼ぶ(その画面を開く)
# @context メニューのボタンを押したプレイヤー
# @input
#   macro {fn}
#       test: を付けない関数のパス(生成器が、あることを確かめている)
# @within function test:ui/dialog/menu_pick

$return run function test:$(fn)
