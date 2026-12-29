#> test:howto/ui/cat_loop
# howto_work.q(アイテム)を1つずつボタンにする
# @context プレイヤー
# @within
#   function test:howto/ui/cat
#   function test:howto/ui/cat_loop

execute unless data storage test: howto_work.q[0] run return 0
function test:howto/ui/cat_item with storage test: howto_work.q[0]
data remove storage test: howto_work.q[0]
function test:howto/ui/cat_loop
