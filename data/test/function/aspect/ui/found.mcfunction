#> test:aspect/ui/found
# 見つけた相の一覧(まとめて混ぜる相を選ぶ)。ポインタで混ぜ方が出る
# @context プレイヤー
# @within
#   function test:aspect/ui/bulk
#   function test:aspect/ui/open

execute unless function test:magic/table/near run return fail
function #oh_my_dat:please
function test:ui/dialog/begin {title:"見つけた相"}
data modify storage test: ui_work.dlg.columns set value 4
data modify storage test: aspect_work.vq set value []
data modify storage test: aspect_work.fq set from storage test: asset.aspects
function test:aspect/ui/found/loop
execute unless data storage test: ui_work.dlg.actions[0] run data modify storage test: ui_work.dlg.body set value {type:"minecraft:plain_message",contents:{text:"まだ無い",color:"gray"}}
execute if data storage test: ui_work.dlg.actions[0] run data modify storage test: ui_work.dlg.actions[].width set value 80
data modify storage test: ui_work.dlg.back set value {label:"戻る",cmd:"function test:aspect/ui/open"}
return run function test:ui/dialog/show
