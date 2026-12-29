#> test:howto/ui/page
# アイテム1つの Dialog を開く。入手先と作り方(クラフターは形も)、使い道を出す
# @context プレイヤー
# @input
#   macro {k, cat}
#       アイテムのキーと、戻る先の分類
# @within function test:howto/ui/cat_item

function test:ui/dialog/begin {title:""}
$data modify storage test: ui_work.dlg.title set from storage test: asset.howto.page.$(k).title
$data modify storage test: ui_work.lines set from storage test: asset.howto.page.$(k).lines
function test:ui/dialog/lines
data modify storage test: ui_work.dlg.body set value {type:"minecraft:plain_message",contents:""}
data modify storage test: ui_work.dlg.body.contents set from storage test: ui_work.joined
data modify storage test: ui_work.dlg.columns set value 1
$data modify storage test: ui_work.dlg.back set value {label:"戻る",cmd:"function test:howto/ui/cat {cat:\"$(cat)\"}"}
return run function test:ui/dialog/show
