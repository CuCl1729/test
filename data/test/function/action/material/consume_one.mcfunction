#> test:action/material/consume_one
# 実行位置 = 鍛冶場マーカー。
# @input
#   macro {id}
#       樽にあるその特殊素材(kind)の枠を、スロットに関わらずすべて取り除く
# @within function test:action/material/consume_loop

$data remove block ~ ~ ~ Items[{components:{"minecraft:custom_data":{test:{material:{kind:"$(id)"}}}}}]
