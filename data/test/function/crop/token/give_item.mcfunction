#> test:crop/token/give_item
# @context プレイヤー
# @input
#   macro {item, count}
#       渡すアイテムと個数
# @within function test:crop/token/give

$give @s $(item) $(count)
$function test:debug/log {msg:" $(item) x$(count)"}
