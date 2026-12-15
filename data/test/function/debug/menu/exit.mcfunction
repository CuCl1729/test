#> test:debug/menu/exit
# 組み立て中の Dialog の閉じるボタンを、ほかのボタンと同じくトリガーで送るボタンにする(back が無ければ目次へ戻る)
# @context メニューを開いたプレイヤー
# @within function test:debug/menu/show

execute unless data storage test: debug_work.dlg.back run data modify storage test: debug_work.dlg.back set value {label:"目次",cmd:"function test:debug/menu"}
function test:debug/menu/btn with storage test: debug_work.dlg.back
data modify storage test: debug_work.dlg.exit_action set from storage test: debug_work.dlg.actions[-1]
data remove storage test: debug_work.dlg.actions[-1]
