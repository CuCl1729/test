#> test:station/give_egg
# 使うとその場にステーションを置けるスポーンエッグを渡す(置いたときは test:trigger/place → test:station/place)
# @context 渡す位置(ステーションのマーカーやプレイヤー)
# @input
#   macro {id}
#       ステーションの種類
# @within function test:station/gone/no_barrel

$function test:station/build_egg {id:"$(id)"}
function test:loot/give
