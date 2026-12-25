#> test:magic/table/elements/list
# 本文に覚えた要素のボタンを足す。種類の順に、種類ごとに行を改め、1行に入るだけ並べる(行の間は asset.magic.plate_break)
# @context プレイヤー(test:magic/table/open から。please 実行済み)
# @within function test:magic/table/open

data modify storage test: magic_table.els_line set value {text:"",extra:[]}
# #mt_rw: 今の行の送り幅、#mt_new: 次のボタンの前で行を改める(種類の頭)、#mt_any: 1つでも出したか
scoreboard players set #mt_rw test.temporary 0
scoreboard players set #mt_any test.temporary 0
data modify storage test: magic_table.kq set from storage test: asset.magic.kinds
function test:magic/table/elements/kinds
# 本文の幅 200(文字は余白を除いた 192 まで並ぶ)。1行の送り幅はこれを超えないよう test:magic/table/elements/btn が改行する
execute if score #mt_any test.temporary matches 1 run data modify storage test: ui_work.dlg.body append value {type:"minecraft:plain_message",width:200,contents:""}
execute if score #mt_any test.temporary matches 1 run data modify storage test: ui_work.dlg.body[-1].contents set from storage test: magic_table.els_line
