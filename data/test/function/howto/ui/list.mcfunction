#> test:howto/ui/list
# 「作り方」の Dialog を開く。分類のボタンが並ぶ(中身は生成した asset.howto)
# @context プレイヤー
# @within
#   function test:howto/ui/cat
#   function test:ui/dialog/menu_run

function test:ui/dialog/begin {title:"作り方"}
data modify storage test: howto_work.q set from storage test: asset.howto.cats
function test:howto/ui/list_loop
return run function test:ui/dialog/show
