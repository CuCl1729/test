#> test:debug/menu/watch_line
# @input
#   macro {name, objective}
#       監視中の1件
# @within function test:debug/menu/watch_loop

$tellraw @s [{text:"・$(name) $(objective) = ",color:white},{score:{name:"$(name)",objective:"$(objective)"},color:yellow},{text:" "},{text:"[×]",color:red,click_event:{action:"run_command",command:"/function test:debug/watch/remove {name:\"$(name)\",objective:\"$(objective)\"}"}}]
