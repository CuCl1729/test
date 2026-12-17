#> test:job/skill/party/look
# 目線の先 radius ブロックまでで最初に当たった、倒れていないほかのプレイヤーに party_pick を付ける(ブロックで止まる)
# @context 使うプレイヤー
# @input
#   macro {radius}
#       届く距離(ブロック)
# @within function test:job/skill/handler/party_buff
$scoreboard players set #party_ray test.temporary $(radius)
scoreboard players operation #party_ray test.temporary *= #10 test.constant
tag @s add party_caster
execute anchored eyes positioned ^ ^ ^0.1 run function test:job/skill/party/ray
tag @s remove party_caster
