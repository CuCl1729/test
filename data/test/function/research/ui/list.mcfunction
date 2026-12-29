#> test:research/ui/list
# 研究の一覧の Dialog を開く。上に知識の量とスキルポイント(と、直前の研究の結果)、下に研究ごとのボタン
# ボタンの色は済(「<名前> [済]」)・研究できる(明るい色)・足りない(灰色)。ポインタを重ねると説明(シートの「説明」)と条件が出て、押すと詳しい画面
# @context プレイヤー
# @within
#   function test:research/ui/detail
#   function test:research/ui/do
#   function test:ui/dialog/menu_run

function #oh_my_dat:please
# 研究を入れる前の進み具合を移す(1人1回だけ)。終わっても oh_my_dat はこのプレイヤーを指したまま
function test:research/sync/known
function test:ui/dialog/begin {title:"研究"}

function test:aspect/ui/amounts
data modify storage test: research_work.kl set value {sp:0}
execute store result storage test: research_work.kl.sp int 1 run scoreboard players get @s test.status.skill_point
function test:research/ui/sp with storage test: research_work.kl
data modify storage test: ui_work.dlg.body set value [{type:"minecraft:plain_message",contents:{text:"",extra:[]}},{type:"minecraft:plain_message",contents:""}]
data modify storage test: ui_work.dlg.body[0].contents.extra set from storage test: aspect_work.amounts
data modify storage test: ui_work.dlg.body[0].contents.extra prepend value {text:" ",color:"aqua"}
data modify storage test: ui_work.dlg.body[1].contents set from storage test: research_work.ksp
execute if data storage test: ui_work.notice run data modify storage test: ui_work.dlg.body prepend value {type:"minecraft:plain_message",contents:""}
execute if data storage test: ui_work.notice run data modify storage test: ui_work.dlg.body[0].contents set from storage test: ui_work.notice
data remove storage test: ui_work.notice

data modify storage test: research_work.ids set from storage test: asset.research_ids
function test:research/ui/list_loop
return run function test:ui/dialog/show
