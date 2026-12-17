#> test:job/ui/list
# ジョブの一覧の Dialog を開く。解放した職業は「<名前> Lv.N」(押すとスキルの画面)、まだのものは「<名前>(未解放)」
# (条件を満たしていれば黄色で、押すと解放する)。ポインタを重ねると説明(シートの「説明」)と、スキルポイントか条件が出る。上に直前の操作の結果
# @context プレイヤー
# @within
#   function test:job/ui/abandon_ask
#   function test:job/ui/abandon_do
#   function test:job/ui/acquire
#   function test:job/ui/reset_ask
#   function test:job/ui/tree
#   function test:job/ui/tree_head
#   function test:job/ui/unlock
#   function test:ui/dialog/menu_run

function #oh_my_dat:please
function test:ui/dialog/begin {title:"ジョブ"}
execute if data storage test: ui_work.notice run data modify storage test: ui_work.dlg.body set value {type:"minecraft:plain_message",contents:""}
execute if data storage test: ui_work.notice run data modify storage test: ui_work.dlg.body.contents set from storage test: ui_work.notice
data remove storage test: ui_work.notice

data modify storage test: job_work.ui_q set from storage test: asset.job.jobs
function test:job/ui/list_loop
return run function test:ui/dialog/show
