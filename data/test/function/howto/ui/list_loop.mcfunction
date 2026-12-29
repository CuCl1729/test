#> test:howto/ui/list_loop
# howto_work.q(分類)を1つずつボタンにする
# @context プレイヤー
# @within
#   function test:howto/ui/list
#   function test:howto/ui/list_loop

execute unless data storage test: howto_work.q[0] run return 0
function test:howto/ui/list_item with storage test: howto_work.q[0]
data remove storage test: howto_work.q[0]
function test:howto/ui/list_loop
