#> test:debug/menu/watch_line
# @input
#   macro {name, objective}
#       監視中の1件
# @within function test:debug/menu/watch_loop

$function test:debug/menu/btn {label:"$(name) $(objective) を外す",cmd:"function test:debug/watch/remove {name:\"$(name)\",objective:\"$(objective)\"}"}
