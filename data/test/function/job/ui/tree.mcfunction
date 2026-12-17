#> test:job/ui/tree
# 職業1つのスキルの Dialog を開く。題は「<名前> Lv.N」、上にスキルポイント(と直前の操作の結果)。
# 未解放の職業なら一覧を開く
# @context プレイヤー
# @input
#   macro {job}
#       職業id
# @within
#   function test:job/ui/abandon_ask
#   function test:job/ui/abandon_do
#   function test:job/ui/acquire
#   function test:job/ui/list_open
#   function test:job/ui/reset_ask
#   function test:job/ui/reset_do
#   function test:job/ui/unlock

function #oh_my_dat:please
$execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.unlocked.$(job) run return run function test:job/ui/list
$data modify storage test: job_work.ui_t set value {job:"$(job)",label:"",lv:0,sp:0}
$data modify storage test: job_work.ui_t.label set from storage test: asset.job.jobs[{id:"$(job)"}].label
$execute store result storage test: job_work.ui_t.lv int 1 run data get storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.$(job).level
$execute store result storage test: job_work.ui_t.sp int 1 run data get storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.$(job).skill_point
return run function test:job/ui/tree_head with storage test: job_work.ui_t
