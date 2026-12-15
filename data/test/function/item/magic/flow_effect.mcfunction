#> test:item/magic/flow_effect
# 「 <アイコン><名前>」を色付きで registry_work.flow に足す
# @input
#   macro {t}
#       効果のid
# @within function test:item/magic/flow_effect_loop
data modify storage test: registry_work.flow append value {text:" ",italic:false}
data modify storage test: registry_work.flow append value {text:"",color:"white",italic:false}
$data modify storage test: registry_work.flow[-1].text set from storage test: asset.magic.effects[{id:"$(t)"}].icon
$data modify storage test: registry_work.flow[-1].color set from storage test: asset.magic.effects[{id:"$(t)"}].color
data modify storage test: registry_work.flow append value {text:"",color:"white",italic:false}
$data modify storage test: registry_work.flow[-1].text set from storage test: asset.magic.effects[{id:"$(t)"}].label
$data modify storage test: registry_work.flow[-1].color set from storage test: asset.magic.effects[{id:"$(t)"}].color
