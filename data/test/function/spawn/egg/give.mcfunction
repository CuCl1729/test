#> test:spawn/egg/give
# 敵の湧き場所のエッグを渡す。ブロックに使うと、その手前のブロックを湧き場所にする(test:trigger/place → test:spawn/egg/place)
# @context もらう人
# @input
#   macro {id}
#       敵のid
# @within function test:debug/menu/enemy_button
$function test:spawn/egg/build {id:"$(id)"}
function test:loot/give
