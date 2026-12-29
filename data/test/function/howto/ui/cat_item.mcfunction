#> test:howto/ui/cat_item
# @context プレイヤー
# @input
#   macro {k, label, cat}
#       アイテムのキーと名前、戻る先の分類
# @within function test:howto/ui/cat_loop

$function test:ui/dialog/btn {label:"$(label)",cmd:"function test:howto/ui/page {k:\"$(k)\",cat:\"$(cat)\"}"}
data modify storage test: ui_work.dlg.actions[-1].width set value 100
