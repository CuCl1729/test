#> test:magic/combo/run_entry
# 行の params もそのまま挙動のマクロ引数として渡す
# @input
#   macro {behavior}
#       呼ぶ挙動の関数名
# @within function test:magic/combo/run
$function test:magic/combo/behavior/$(behavior) with storage test: combo_work.call
