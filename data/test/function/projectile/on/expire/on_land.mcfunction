#> test:projectile/on/expire/on_land
# 射程が切れた所で次の段を始め、弾は消える
# @context 次の段が「着弾で」の投射体
# @within function test:projectile/event_type
execute at @s run function test:magic/chain/next
scoreboard players set #event_result test.temporary 2
