#> test:job/skill/party/ray
# 実行位置 = 視線の上の点。当たり判定がこの点を含む、倒れていないほかのプレイヤーがいれば party_pick を付けて止める。
# 空気でないブロックに当たったら止める。どちらでもなければ 0.1 進める(#party_ray 回まで。test:research/scan/ray と同じ判定)
# @context 使うプレイヤー
# @within
#   function test:job/skill/party/look
#   function test:job/skill/party/ray
execute positioned ~-0.99 ~-0.99 ~-0.99 as @a[dx=0,tag=!party_caster,tag=!downed,scores={test.status.alive=1}] positioned ~0.99 ~0.99 ~0.99 if entity @s[dx=0] run tag @s add party_pick
execute if entity @a[tag=party_pick,limit=1] run return 1
execute unless block ~ ~ ~ #minecraft:air run return 0
scoreboard players remove #party_ray test.temporary 1
execute if score #party_ray test.temporary matches 1.. positioned ^ ^ ^0.1 run function test:job/skill/party/ray
