#> test:howto/ui/cat
# 分類1つの Dialog を開く。アイテムのボタンが並ぶ
# @context プレイヤー
# @input
#   macro {cat}
#       分類
# @within
#   function test:howto/ui/list_item
#   function test:howto/ui/page

function test:ui/dialog/begin {title:"作り方"}
data modify storage test: ui_work.dlg.columns set value 3
$data modify storage test: howto_work.q set from storage test: asset.howto.list.$(cat)
$data modify storage test: howto_work.q[].cat set value "$(cat)"
function test:howto/ui/cat_loop
data modify storage test: ui_work.dlg.back set value {label:"戻る",cmd:"function test:howto/ui/list"}
return run function test:ui/dialog/show
