#> test:debug/watch/remove
# サイドバーの行も消す
# @input
#   macro {name, objective}
#       監視をやめるスコア
# @within function test:debug/menu/watch_line

$data remove storage test: debug.watch[{name:"$(name)",objective:"$(objective)"}]
$scoreboard players reset $(objective)/$(name) test.debug.display

$function test:debug/menu/done {msg:"$(name) $(objective) を監視から外しました",page:"/page/watch"}
