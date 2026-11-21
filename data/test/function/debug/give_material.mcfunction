#> test:debug/give_material
# 型紙は1個、それ以外は20個、インベントリに直接渡す(test:item/material/give)
# @context プレイヤー
# @input
#   macro {id}
#       素材のid
# @within function test:debug/give_materials_loop

$execute if data storage test: asset.material.$(id){role:"pattern"} run return run function test:item/material/give {id:"$(id)",count:1}
$function test:item/material/give {id:"$(id)",count:20}
