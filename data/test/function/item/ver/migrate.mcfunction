#> test:item/ver/migrate
# 版 k の移し替えの手順を storage test: loot.item に当てる
# @input
#   macro {k}
#       版の番号
# @within function test:item/ver/upgrade_loop

$function test:item/ver/migrate/v$(k)
