#> test:spawn/egg/give
# 敵の湧き場所のエッグを渡す。ブロックに使うと、その手前のブロックを湧き場所にする(test:trigger/place → test:spawn/egg/place)
# @context もらう人
# @input
#   macro {id, level}
#       敵のid / 出す敵のレベル
# @public
$function test:spawn/egg/build {id:"$(id)",level:$(level)}
function test:loot/give
