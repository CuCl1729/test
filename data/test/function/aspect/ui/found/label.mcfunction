#> test:aspect/ui/found/label
# @input
#   macro {label, color, have}
#       相と量
# @within function test:aspect/ui/found/one

$data modify storage test: ui_work.dlg.actions[-1].label set value {text:"$(label) $(have)",color:"$(color)"}
