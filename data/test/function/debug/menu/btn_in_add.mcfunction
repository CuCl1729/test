#> test:debug/menu/btn_in_add
# 欄の値と番号を送るボタンを Dialog に足す(文字は後で test:debug/menu/btn_in が入れる)
# @context メニューを開いたプレイヤー
# @input
#   macro {ph, pad, n}
#       欄の置き場所 / 番号を4桁にする0 / 番号
# @within function test:debug/menu/btn_in

$data modify storage test: debug_work.dlg.actions append value {label:"",action:{type:"dynamic/run_command",template:"/trigger test.ui.dialog.debug set $(ph)$(pad)$(n)"}}
