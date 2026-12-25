#> test:job/ui/reset_ask
# 「スキルをリセット」のボタン。戦闘中は断る。外れるスキルとリセット後のポイントを見せて確かめる Dialog を出す
# @context プレイヤー
# @input
#   macro {job}
#       職業id
# @within function test:job/ui/tree/head

$execute store result score #ask_ok test.temporary run function test:job/ui/ask/open {job:"$(job)"}
execute if score #ask_ok test.temporary matches 0 run return 0

$execute store result score #reset_point test.temporary run data get storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.$(job).level
scoreboard players remove #reset_point test.temporary 1
execute if score #reset_point test.temporary matches ..-1 run scoreboard players set #reset_point test.temporary 0

function test:ui/dialog/begin {title:"スキルのリセット"}
$data modify entity @n[tag=text] text set value [{text:"",color:"gray"},{nbt:'asset.job.jobs[{id:"$(job)"}].label',storage:"test:",interpret:true,color:"white"},{text:"\n外れる: "},{nbt:"job_work.reset_names[]",storage:"test:",interpret:true,separator:"、",color:"white"},{text:"\nリセット後のポイント: "},{score:{name:"#reset_point",objective:"test.temporary"},color:"white"}]
$return run function test:job/ui/ask/show {job:"$(job)",yes:"リセットする",do:"reset_do"}
