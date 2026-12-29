#> test:aspect/ui/open/picked
# 1つ目に選んだ相を本文に出す
# @input
#   macro {id}
#       1つ目に選んだ相
# @within function test:aspect/ui/open

data modify storage test: ui_work.dlg.body[-1].contents set value {text:"",extra:[{text:""},{text:" ＋ ？",color:"gray"}]}
$data modify storage test: ui_work.dlg.body[-1].contents.extra[0].text set from storage test: asset.aspects[{id:"$(id)"}].label
$data modify storage test: ui_work.dlg.body[-1].contents.extra[0].color set from storage test: asset.aspects[{id:"$(id)"}].color
