#> test:magic/timer/tick
# 持ち主が使えない状態(死亡・ダウン・ログアウト・別の次元・ターン制の戦闘)になったら、何も出さずに終わる。
# 自己から出た目印は持ち主の位置と向きについて動く。時間が来たら目印の所で次の段を始めて消える
# @context 「時間で」を待つ目印(test:tick から毎 tick、at @s)
# @within function test:tick
execute if entity @s[tag=kill] run return 0
execute unless function test:magic/owner/find run return run function test:magic/periodic/emitter_end

execute if entity @s[tag=timer_follow] at @a[tag=magic_owner,limit=1] rotated as @a[tag=magic_owner,limit=1] run teleport @s ~ ~ ~ ~ ~
tag @a remove magic_owner

scoreboard players remove @s test.device.timer 1
execute if score @s test.device.timer matches 1.. run return 0
execute at @s run function test:magic/chain/next
tag @s add kill
