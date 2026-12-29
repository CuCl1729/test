#> test:altar/give
# 祭壇のエッグを渡す
# @context もらう人
# @input
#   macro {id}
#       祭壇のid
# @within function test:debug/menu/altar_button
$function test:altar/egg {id:"$(id)"}
function test:loot/give
