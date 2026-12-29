#> test:aspect/ui/bulk/btn
# @context プレイヤー
# @input
#   macro {id, n}
#       混ぜてできる相と数
# @within function test:aspect/ui/bulk

$function test:ui/dialog/btn {label:"$(n)個混ぜる",cmd:"function test:aspect/ui/bulk/do {id:\"$(id)\",n:$(n)}"}
