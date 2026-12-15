#> test:debug/menu/link
# チャットに出すデバッグ用のボタンを storage test: debug_work.link.<key> に作る。tellraw では {storage:"test:",nbt:"debug_work.link.<key>",interpret:true} で出す
# コマンドは storage test: debug.links に通し番号で控え(新しい500個まで)、ボタンは /trigger test.ui.dialog.debug set -<番号> を送る
# (権限の要るコマンドを直接送ると、クライアントが毎回確認の画面を出すため)。押せるのはデバッグメニューを開いたことのある人(tag=debug_user)だけ
# @context デバッグ用の関数を実行しているもの
# @input
#   macro {key, label, cmd}
#       置き場所の名前 / ボタンの文字 / 実行するコマンド(先頭の / なし。' を含まない)
# @within
#   function test:debug/check_veins_differ
#   function test:debug/check_veins_mine
#   function test:debug/check_veins_missing
#   function test:debug/menu/done
#   function test:debug/mine_load
#   function test:debug/npc_list_show
#   function test:debug/quest_list_line
#   function test:debug/vein_loaded

scoreboard players add #link_next test.debug.enabled 1
execute store result storage test: debug_work.lk.id int 1 run scoreboard players get #link_next test.debug.enabled
$data modify storage test: debug.links append value {cmd:'$(cmd)'}
data modify storage test: debug.links[-1].id set from storage test: debug_work.lk.id
execute if data storage test: debug.links[500] run data remove storage test: debug.links[0]
$data modify storage test: debug_work.lk.key set value "$(key)"
$data modify storage test: debug_work.lk.label set value "$(label)"
function test:debug/menu/link_make with storage test: debug_work.lk
tag @s[type=player] add debug_user
scoreboard players enable @s[type=player] test.ui.dialog.debug
