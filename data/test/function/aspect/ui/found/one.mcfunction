#> test:aspect/ui/found/one
# @context プレイヤー(please 実行済み)
# @input
#   macro {id}
#       混ぜてできる相
# @within function test:aspect/ui/found/loop

$execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.aspect.known.$(id) run return 0
$execute store result storage test: aspect_work.v.have int 1 run scoreboard players get @s test.aspect.$(id)
$function test:ui/dialog/btn {label:"",cmd:"function test:aspect/ui/bulk {id:\"$(id)\"}"}
function test:aspect/ui/found/label with storage test: aspect_work.v
function test:aspect/ui/recipe
data modify storage test: ui_work.dlg.actions[-1].tooltip set from storage test: aspect_work.r
