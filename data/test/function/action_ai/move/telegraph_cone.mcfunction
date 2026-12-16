#> test:action_ai/move/telegraph_cone
# @context 敵(実行位置は敵)
# @input
#   macro {range, half, mid}
# @within function test:action_ai/move/telegraph

$execute rotated ~-$(half) 0 positioned ^ ^ ^$(mid) run particle minecraft:dust{color:[0.6,0.2,0.8],scale:1.2} ~ ~0.2 ~ 0 0 0 0 1 force @a[distance=..48]
$execute rotated ~-$(half) 0 positioned ^ ^ ^$(range) run particle minecraft:dust{color:[0.6,0.2,0.8],scale:1.2} ~ ~0.2 ~ 0 0 0 0 1 force @a[distance=..48]
$execute rotated ~ 0 positioned ^ ^ ^$(mid) run particle minecraft:dust{color:[0.6,0.2,0.8],scale:1.2} ~ ~0.2 ~ 0 0 0 0 1 force @a[distance=..48]
$execute rotated ~ 0 positioned ^ ^ ^$(range) run particle minecraft:dust{color:[0.6,0.2,0.8],scale:1.2} ~ ~0.2 ~ 0 0 0 0 1 force @a[distance=..48]
$execute rotated ~$(half) 0 positioned ^ ^ ^$(mid) run particle minecraft:dust{color:[0.6,0.2,0.8],scale:1.2} ~ ~0.2 ~ 0 0 0 0 1 force @a[distance=..48]
$execute rotated ~$(half) 0 positioned ^ ^ ^$(range) run particle minecraft:dust{color:[0.6,0.2,0.8],scale:1.2} ~ ~0.2 ~ 0 0 0 0 1 force @a[distance=..48]
