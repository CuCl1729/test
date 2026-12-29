#> test:aspect/ui/open/btn
# @context プレイヤー
# @input
#   macro {id, label, color, have}
#       相と量
# @within function test:aspect/ui/open/loop

$function test:ui/dialog/btn {label:"",cmd:"function test:aspect/ui/pick {id:\"$(id)\"}"}
$data modify storage test: ui_work.dlg.actions[-1].label set value {text:"$(label) $(have)",color:"$(color)"}
