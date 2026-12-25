#> test:projectile/expire
# 射程が尽きた弾。expire のハンドラが残すと決めた時(#event_result が 1)だけ0を返して飛び続け、ほかは消して1を返す
# @context 投射体
# @within function test:projectile/move/body
function test:projectile/event {event:"expire"}
execute if score #event_result test.temporary matches 1 run return 0
function test:projectile/kill
return 1
