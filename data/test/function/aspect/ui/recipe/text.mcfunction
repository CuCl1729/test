#> test:aspect/ui/recipe/text
# @input
#   macro {a, b}
#       混ぜる相
# @within function test:aspect/ui/recipe

data modify storage test: aspect_work.r set value {text:"",extra:[{text:""},{text:" ＋ ",color:"gray"},{text:""}]}
$data modify storage test: aspect_work.r.extra[0].text set from storage test: asset.aspects[{id:"$(a)"}].label
$data modify storage test: aspect_work.r.extra[0].color set from storage test: asset.aspects[{id:"$(a)"}].color
$data modify storage test: aspect_work.r.extra[2].text set from storage test: asset.aspects[{id:"$(b)"}].label
$data modify storage test: aspect_work.r.extra[2].color set from storage test: asset.aspects[{id:"$(b)"}].color
