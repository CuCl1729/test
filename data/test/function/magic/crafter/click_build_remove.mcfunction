#> test:magic/crafter/click_build_remove
# @context クラフター本体
# @input
#   macro {i}
#       組み立て列から取り除く位置
# @within function test:magic/crafter/click_build
$data remove entity @s data.crafter_ui.build[$(i)]
