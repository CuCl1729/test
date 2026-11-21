#> test:debug/inspect/self
# 自分の状態を表示する
# @context 操作したプレイヤー
# @within function test:debug/menu/page/state

tag @s add debug_viewer
function test:debug/inspect/show
tag @s remove debug_viewer
