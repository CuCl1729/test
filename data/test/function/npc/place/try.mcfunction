#> test:npc/place/try
# 読み込まれていて、まだ無ければ置く
# @input
#   macro {dim, x, y, z}
#       置く NPC と、置くマップ(action / turn)
# @within function test:npc/place/loop

$execute in test:$(dim) unless loaded $(x) $(y) $(z) run return 0
$execute in test:$(dim) positioned $(x) $(y) $(z) align xyz positioned ~0.5 ~ ~0.5 if entity @e[type=interaction,tag=npc_i,distance=..0.5] run return 0
$execute in test:$(dim) positioned $(x) $(y) $(z) align xyz positioned ~0.5 ~ ~0.5 run function test:npc/place/summon with storage test: npc_work.p
