#> test:job/ui/abandon_ask
# 「職業を手放す」のボタン。戦闘中は断る。レベルと取ったスキルを見せて確かめる Dialog を出す
# @context プレイヤー
# @input
#   macro {job}
#       手放す職業
# @within function test:job/ui/tree_head
function #oh_my_dat:please
$execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.unlocked.$(job) run return run function test:job/ui/list
execute if score @s test.battle.id matches 1.. run data modify storage test: ui_work.notice set value {text:"戦闘中はできない",color:"red"}
$execute if score @s test.battle.id matches 1.. run return run function test:job/ui/tree {job:"$(job)"}

data modify storage test: job_work.reset_names set value []
$data modify storage test: job_work.reset_queue set from storage test: asset.job.jobs[{id:"$(job)"}].skills
$function test:job/reset/names_loop {job:"$(job)"}
execute unless data storage test: job_work.reset_names[0] run data modify storage test: job_work.reset_names append value "なし"
$execute store result score #abandon_lv test.temporary run data get storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.$(job).level

function test:ui/dialog/begin {title:"職業を手放す"}
# nbt と score の部品は Dialog では読まれないので、文字表示のエンティティで文字にしてから使う
$data modify entity @n[tag=text] text set value [{text:"",color:"gray"},{nbt:'asset.job.jobs[{id:"$(job)"}].label',storage:"test:",interpret:true,color:"white"},{text:" Lv."},{score:{name:"#abandon_lv",objective:"test.temporary"},color:"white"},{text:"\n失うスキル: "},{nbt:"job_work.reset_names[]",storage:"test:",interpret:true,separator:"、",color:"white"},{text:"\nレベルとスキルポイントも失う"}]
data modify storage test: ui_work.dlg.body set value {type:"minecraft:plain_message",contents:""}
data modify storage test: ui_work.dlg.body.contents set from entity @n[tag=text] text
$function test:ui/dialog/btn {label:"",cmd:"function test:job/ui/abandon_do {job:\"$(job)\"}"}
data modify storage test: ui_work.dlg.actions[-1].label set value {text:"手放す",color:"red"}
$data modify storage test: ui_work.dlg.back set value {label:"やめる",cmd:"function test:job/ui/tree {job:\"$(job)\"}"}
return run function test:ui/dialog/show
