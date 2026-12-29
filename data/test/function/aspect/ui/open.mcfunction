#> test:aspect/ui/open
# 相を混ぜる Dialog。相のボタンを2つ続けて押すと混ぜる(test:aspect/ui/pick)。閉じるボタンは魔法台へ「戻る」
# @context プレイヤー
# @within
#   function test:aspect/ui/found
#   function test:aspect/ui/pick
#   function test:magic/table/open

execute unless function test:magic/table/near run return fail
function #oh_my_dat:please
function test:ui/dialog/begin {title:"相"}
data modify storage test: ui_work.dlg.columns set value 5
data modify storage test: aspect_work.p set value {id:""}
data modify storage test: aspect_work.p.id set from storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.aspect.pick
data modify storage test: ui_work.dlg.body set value [{type:"minecraft:plain_message",contents:{text:"2つ選んで混ぜる",color:"gray"}}]
execute unless data storage test: aspect_work.p{id:""} run function test:aspect/ui/open/picked with storage test: aspect_work.p
# 知らせは案内の行に置き換える(行が増えるとボタンの位置がずれて、続けて押しにくい)
execute if data storage test: ui_work.notice run data modify storage test: ui_work.dlg.body[-1].contents set from storage test: ui_work.notice
data remove storage test: ui_work.notice

data modify storage test: aspect_work.vq set from storage test: asset.aspects
function test:aspect/ui/open/loop
function test:ui/dialog/btn {label:"見つけた相",cmd:"function test:aspect/ui/found"}
data modify storage test: ui_work.dlg.actions[].width set value 80
data modify storage test: ui_work.dlg.back set value {label:"戻る",cmd:"function test:magic/table/open"}
return run function test:ui/dialog/show
