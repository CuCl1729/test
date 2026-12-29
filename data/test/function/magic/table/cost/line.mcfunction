#> test:magic/table/cost/line
# 要る相を本文に1行で足す(足りないものは赤)
# @context プレイヤー(test:magic/table/cost の直後)
# @within function test:magic/table/open

data modify storage test: ui_work.dlg.body append value {type:"minecraft:plain_message",contents:{text:"相",color:"gray",extra:[]}}
data modify storage test: ui_work.lines set from storage test: aspect_work.lines
function test:magic/table/cost/line_loop
