#> test:job/ui/abandon_ask
# 「職業を手放す」のボタン。戦闘中は断る。レベルと取ったスキルを見せて確かめる Dialog を出す
# @context プレイヤー
# @input
#   macro {job}
#       手放す職業
# @within function test:job/ui/tree/head
$execute store result score #ask_ok test.temporary run function test:job/ui/ask/open {job:"$(job)"}
execute if score #ask_ok test.temporary matches 0 run return 0

$execute store result score #abandon_lv test.temporary run data get storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.data.$(job).level

function test:ui/dialog/begin {title:"職業を手放す"}
$data modify entity @n[tag=text] text set value [{text:"",color:"gray"},{nbt:'asset.job.jobs[{id:"$(job)"}].label',storage:"test:",interpret:true,color:"white"},{text:" Lv."},{score:{name:"#abandon_lv",objective:"test.temporary"},color:"white"},{text:"\n失うスキル: "},{nbt:"job_work.reset_names[]",storage:"test:",interpret:true,separator:"、",color:"white"},{text:"\nレベルとスキルポイントも失う"}]
$return run function test:job/ui/ask/show {job:"$(job)",yes:"手放す",do:"abandon_do"}
