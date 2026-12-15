#> test:job/ui/reset_ask
# 「スキルをリセット」のボタン。戦闘中は断る。外れるスキルとリセット後のポイントを見せて確かめる Dialog を出す
# @context プレイヤー
# @input
#   macro {job}
#       職業id
# @within function test:job/ui/tree_head

function #oh_my_dat:please
$execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.unlocked.$(job) run return run function test:job/ui/list
execute if score @s test.battle.id matches 1.. run data modify storage test: ui_work.notice set value {text:"戦闘中はできない",color:"red"}
$execute if score @s test.battle.id matches 1.. run return run function test:job/ui/tree {job:"$(job)"}

data modify storage test: job_work.reset_names set value []
$data modify storage test: job_work.reset_queue set from storage test: asset.job.jobs[{id:"$(job)"}].skills
$function test:job/reset/names_loop {job:"$(job)"}
execute unless data storage test: job_work.reset_names[0] run data modify storage test: job_work.reset_names append value "なし"
$execute store result score #reset_point test.temporary run data get storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.$(job).level
scoreboard players remove #reset_point test.temporary 1
execute if score #reset_point test.temporary matches ..-1 run scoreboard players set #reset_point test.temporary 0

function test:ui/dialog/begin {title:"スキルのリセット"}
# nbt と score の部品は Dialog では読まれないので、文字表示のエンティティで文字にしてから使う
$data modify entity @n[tag=text] text set value [{text:"",color:"gray"},{nbt:'asset.job.jobs[{id:"$(job)"}].label',storage:"test:",interpret:true,color:"white"},{text:"\n外れる: "},{nbt:"job_work.reset_names[]",storage:"test:",interpret:true,separator:"、",color:"white"},{text:"\nリセット後のポイント: "},{score:{name:"#reset_point",objective:"test.temporary"},color:"white"}]
data modify storage test: ui_work.dlg.body set value {type:"minecraft:plain_message",contents:""}
data modify storage test: ui_work.dlg.body.contents set from entity @n[tag=text] text
$function test:ui/dialog/btn {label:"",cmd:"function test:job/ui/reset_do {job:\"$(job)\"}"}
data modify storage test: ui_work.dlg.actions[-1].label set value {text:"リセットする",color:"red"}
$data modify storage test: ui_work.dlg.back set value {label:"やめる",cmd:"function test:job/ui/tree {job:\"$(job)\"}"}
return run function test:ui/dialog/show
