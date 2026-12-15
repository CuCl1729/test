#> test:research/ui/detail
# 研究1つの Dialog を開く。条件を1行ずつ(満たしていれば緑、足りなければ赤)出し、全部満たしていれば「研究する」を出す
# @context プレイヤー
# @input
#   macro {id}
#       研究のid
# @within function test:research/ui/list_item

function #oh_my_dat:please
$function test:research/eval {id:"$(id)"}
function test:ui/dialog/begin {title:""}
data modify storage test: ui_work.dlg.title set from storage test: research_work.item.components."minecraft:custom_name"
data modify storage test: ui_work.dlg.columns set value 1

data modify storage test: ui_work.lines set from storage test: research_work.lore
execute if score #rs_done test.temporary matches 1 run data modify storage test: ui_work.lines append value {text:"研究済み",color:"gray"}
function test:ui/dialog/lines
execute if data storage test: ui_work.joined.extra[0] run data modify storage test: ui_work.dlg.body set value {type:"minecraft:plain_message",contents:""}
execute if data storage test: ui_work.joined.extra[0] run data modify storage test: ui_work.dlg.body.contents set from storage test: ui_work.joined

$execute if score #rs_done test.temporary matches 0 if score #rs_ok test.temporary matches 1 run function test:ui/dialog/btn {label:"研究する",cmd:"function test:research/ui/do {id:\"$(id)\"}"}
data modify storage test: ui_work.dlg.back set value {label:"戻る",cmd:"function test:research/ui/list"}
return run function test:ui/dialog/show
