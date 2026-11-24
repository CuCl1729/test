#> test:action_ai/step_to
# 進む先(実行位置 = 足の高さ。向きは敵)へ動く。0.3 先(^ ^ ^0.3)に壁があれば止まり、その壁が1段なら段の上へ上る。
# 足元が空なら1段下りる。水や2段以上の段差には入らない(その場に止まる)
# @context 敵
# @input
#   macro {lift}
#       足の高さから実際に置く高さまで(浮く敵は1)
# @within function test:action_ai/step
$execute if block ~ ~ ~ #test:ai_passable if block ~ ~1 ~ #test:ai_passable if block ^ ^ ^0.3 #test:ai_passable if block ^ ^1 ^0.3 #test:ai_passable unless block ~ ~-1 ~ #test:ai_passable unless block ~ ~-1 ~ #test:ai_liquid run return run tp @s ~ ~$(lift) ~
$execute if block ~ ~ ~ #test:ai_passable if block ~ ~1 ~ #test:ai_passable if block ~ ~-1 ~ #test:ai_passable unless block ~ ~-2 ~ #test:ai_passable unless block ~ ~-2 ~ #test:ai_liquid positioned ~ ~-1 ~ run return run tp @s ~ ~$(lift) ~
$execute unless block ^ ^ ^0.3 #test:ai_passable unless block ^ ^ ^0.3 #test:ai_liquid if block ^ ^1 ^0.3 #test:ai_passable if block ^ ^2 ^0.3 #test:ai_passable if block ~ ~1 ~ #test:ai_passable if block ~ ~2 ~ #test:ai_passable positioned ^ ^1 ^0.3 run return run tp @s ~ ~$(lift) ~
