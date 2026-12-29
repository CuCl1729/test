#> test:howto/ui/list_item
# @context プレイヤー
# @input
#   macro {id, label}
#       分類
# @within function test:howto/ui/list_loop

$function test:ui/dialog/btn {label:"$(label)",cmd:"function test:howto/ui/cat {cat:\"$(id)\"}"}
