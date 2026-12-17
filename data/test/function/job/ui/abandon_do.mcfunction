#> test:job/ui/abandon_do
# 確かめる Dialog の「手放す」。手放せたら一覧に、断られたらスキルの画面に戻って理由を出す
# @context プレイヤー
# @input
#   macro {job}
#       手放す職業
# @within function test:job/ui/abandon_ask
function #oh_my_dat:please
$execute store success score #abandon_ok test.temporary run function test:job/abandon/run {job:"$(job)"}
execute if score #abandon_ok test.temporary matches 1 run data modify storage test: ui_work.notice set value {text:"手放した",color:"green"}
execute if score #abandon_ok test.temporary matches 1 run return run function test:job/ui/list
execute if score #abandon_why test.temporary matches 1 run data modify storage test: ui_work.notice set value {text:"戦闘中はできない",color:"red"}
execute if score #abandon_why test.temporary matches 2 run data modify storage test: ui_work.notice set value {text:"",color:"red",extra:[{text:""},"の前提なので手放せない"]}
execute if score #abandon_why test.temporary matches 2 run data modify storage test: ui_work.notice.extra[0].text set from storage test: job_work.abandon_by
$return run function test:job/ui/tree {job:"$(job)"}
