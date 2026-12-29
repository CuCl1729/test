#> test:magic/table/line/list
# 並べた要素と、作れるか(作れる: 緑 / 作れない: 理由を赤 / 空: 灰色)を本文に足す。
# 要素は段ごとに縦の列(アイコンだけ。同じ要素は ×数)、段の間につなぎのアイコン。名前はポインタを重ねると出る。
# 最後の段の形態(magic_table.form)と届け方の数(#mt_del)も数える(付かない要素のボタンを暗くするため)
# @context プレイヤー(test:magic/table/load の後)
# @within function test:magic/table/open

data modify storage test: magic_table.st set value [{cells:[],w:0}]
scoreboard players set #mt_rows test.temporary 0
execute if data storage test: magic_table.build[0] run scoreboard players set #mt_rows test.temporary 1
data modify storage test: magic_table.cur set value {flags:{}}
scoreboard players set #mt_del test.temporary 0
data modify storage test: magic_table.q set from storage test: magic_table.build
function test:magic/table/line/loop
# 最後の段の形態(つなぎの after と比べる形。空・つなぎで終わる・形が無いときは "-" で、どのつなぎにも合わない)
data modify storage test: link_form set value {form:"-"}
data modify storage test: link_form.form set from storage test: magic_table.cur.form
data modify storage test: link_form.flags set from storage test: magic_table.cur.flags
function test:magic/crafter/link_form
data modify storage test: magic_table.form set from storage test: link_form.form
data modify storage test: magic_table.line set value {text:"",extra:[]}
scoreboard players set #mt_r test.temporary 0
function test:magic/table/line/row_loop
execute if data storage test: magic_table.line.extra[0] run data modify storage test: ui_work.dlg.body append value {type:"minecraft:plain_message",contents:""}
execute if data storage test: magic_table.line.extra[0] run data modify storage test: ui_work.dlg.body[-1].contents set from storage test: magic_table.line

data modify storage test: magic_table.state set value {text:"要素を追加してください",color:"gray"}
execute if score #mt_ok test.temporary matches 1 run data modify storage test: magic_table.state set value {text:"クラフトできます",color:"green"}
execute if score #mt_ok test.temporary matches 1 if score #asp_ok test.temporary matches 0 run data modify storage test: magic_table.state set value {text:"相が足りません",color:"red"}
execute if score #mt_ok test.temporary matches 0 if data storage test: magic_table.build[0] run data modify storage test: magic_table.state set value {text:"組み合わせが不正です",color:"red"}
execute if score #mt_ok test.temporary matches 0 if data storage test: magic_table.build[0] if data storage test: registry_work.invalid_reason run data modify storage test: magic_table.state.text set from storage test: registry_work.invalid_reason
data modify storage test: ui_work.dlg.body append value {type:"minecraft:plain_message",contents:""}
data modify storage test: ui_work.dlg.body[-1].contents set from storage test: magic_table.state
