#> test:job/ui/reset_do
# 確かめる Dialog の「リセットする」。リセットして(test:job/reset/run)スキルの画面に戻り、結果を出す
# @context プレイヤー
# @input
#   macro {job}
#       職業id
# @within function test:job/ui/reset_ask

function #oh_my_dat:please
$execute store success score #reset_ok test.temporary run function test:job/reset/run {job:"$(job)"}
data modify storage test: ui_work.notice set value {text:"リセットした",color:"green"}
execute if score #reset_ok test.temporary matches 0 run data modify storage test: ui_work.notice set value {text:"戦闘中はできない",color:"red"}
$return run function test:job/ui/tree {job:"$(job)"}
