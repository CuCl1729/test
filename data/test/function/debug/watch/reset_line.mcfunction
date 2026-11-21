#> test:debug/watch/reset_line
# @input
#   macro {name, objective}
#       サイドバーから消す1件
# @within function test:debug/watch/clear_loop

$scoreboard players reset $(objective)/$(name) test.debug.display
