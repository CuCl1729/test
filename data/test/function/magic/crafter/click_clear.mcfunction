#> test:magic/crafter/click_clear
# 中段の内容を全部消す
# @context クラフター本体
# @within function test:magic/crafter/process_clicks

data modify entity @s data.crafter_ui.build set value []
