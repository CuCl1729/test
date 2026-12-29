#> test:aspect/ui/visible
# 画面に出す相なら 1 を返し、量を aspect_work.v.have に入れる。基本の相、見つけた相、1つでも持っている相を出す
# @context プレイヤー(please 実行済み)。aspect_work.v = 相の定義(asset.aspects の1つ)
# @input
#   macro {id}
#       相
# @within
#   function test:aspect/ui/amounts/loop
#   function test:aspect/ui/open/loop

$execute store result storage test: aspect_work.v.have int 1 run scoreboard players get @s test.aspect.$(id)
execute unless data storage test: aspect_work.v.mix run return 1
$execute if score @s test.aspect.$(id) matches 1.. run return 1
$execute if data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.aspect.known.$(id) run return 1
return fail
