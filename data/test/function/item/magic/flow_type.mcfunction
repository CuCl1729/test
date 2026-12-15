#> test:item/magic/flow_type
# そのアイコンと名前を色付きで registry_work.flow に足す
# @input
#   macro {t}
#       形態のid
# @within function test:item/magic/flow_stage
data modify storage test: registry_work.flow append value {text:"",color:"white",italic:false}
$data modify storage test: registry_work.flow[-1].text set from storage test: asset.magic.types[{id:"$(t)"}].icon
$data modify storage test: registry_work.flow[-1].color set from storage test: asset.magic.types[{id:"$(t)"}].color
data modify storage test: registry_work.flow append value {text:"",color:"white",italic:false}
$data modify storage test: registry_work.flow[-1].text set from storage test: asset.magic.types[{id:"$(t)"}].label
$data modify storage test: registry_work.flow[-1].color set from storage test: asset.magic.types[{id:"$(t)"}].color
