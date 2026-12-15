#> test:item/refresh/list_slot
# storage test: item_ref.e を欄 <pre><n> で始める
# @input
#   macro {pre, n}
#       欄の名前の頭(container. / enderchest.)と番号
# @within function test:item/refresh/list_one

$data modify storage test: item_ref.e set value {slot:"$(pre)$(n)"}
