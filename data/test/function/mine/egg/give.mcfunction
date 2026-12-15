#> test:mine/egg/give
# 使った場所(その面の手前のブロックの角)に、両マップで鉱脈のアマスタを置く
# スポーンエッグを渡す(使ったときは test:trigger/place → test:mine/egg/place)。名前はその鉱脈の原石
# @context 渡す相手
# @input
#   macro {id}
#       鉱脈のid
# @within function test:debug/menu/vein_button
$function test:mine/egg/build {id:"$(id)"}
function test:loot/give
