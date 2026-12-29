#> test:smith/write/fx_one
# レベルごとの中身(fx[レベル−1])は生成スクリプトが作ってある。シートの上限が下がって無いときは最後のもの
# @input
#   macro {id, lv}
# @within function test:smith/write/fx_loop

$execute unless data storage test: asset.action.materials[{id:"$(id)"}].fx[0] run return 0
$data modify storage test: smith.h set from storage test: asset.action.materials[{id:"$(id)"}]
data modify storage test: smith.fa set value {i:0}
data modify storage test: smith.fa.on set from storage test: smith.h.on
$scoreboard players set #sm_l test.temporary $(lv)
execute store result storage test: smith.fa.i int 1 run scoreboard players remove #sm_l test.temporary 1
function test:smith/write/fx_put with storage test: smith.fa
