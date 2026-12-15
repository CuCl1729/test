#> test:gather/egg/give
# 使った場所に、その採取物の採取ポイントを置くスポーンエッグを渡す
# (使ったときは test:trigger/place → test:gather/egg/place)
# @context 渡す相手
# @input
#   macro {type}
#       採取物のid
# @within function test:debug/give_gather_eggs_loop
$function test:gather/egg/build {type:"$(type)"}
function test:loot/give
