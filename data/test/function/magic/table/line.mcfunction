#> test:magic/table/line
# 並べた要素(1行。アイコンと名前を要素の色で空白区切り、つなぎは前後を → にする)と、作れるか(作れる: 緑 / 作れない: 理由を赤 / 空: 灰色)を本文に足す
# @context プレイヤー(test:magic/table/load の後)
# @within function test:magic/table/open

data modify storage test: magic_table.line set value {text:"",extra:[]}
scoreboard players set #mt_sep test.temporary 0
data modify storage test: magic_table.q set from storage test: magic_table.build
function test:magic/table/line_loop
execute if data storage test: magic_table.line.extra[0] run data modify storage test: ui_work.dlg.body append value {type:"minecraft:plain_message",contents:""}
execute if data storage test: magic_table.line.extra[0] run data modify storage test: ui_work.dlg.body[-1].contents set from storage test: magic_table.line

data modify storage test: magic_table.state set value {text:"要素を追加してください",color:"gray"}
execute if score #mt_ok test.temporary matches 1 run data modify storage test: magic_table.state set value {text:"クラフトできます",color:"green"}
execute if score #mt_ok test.temporary matches 0 if data storage test: magic_table.build[0] run data modify storage test: magic_table.state set value {text:"組み合わせが不正です",color:"red"}
execute if score #mt_ok test.temporary matches 0 if data storage test: magic_table.build[0] if data storage test: registry_work.invalid_reason run data modify storage test: magic_table.state.text set from storage test: registry_work.invalid_reason
data modify storage test: ui_work.dlg.body append value {type:"minecraft:plain_message",contents:""}
data modify storage test: ui_work.dlg.body[-1].contents set from storage test: magic_table.state
