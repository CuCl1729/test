#> test:battle/action/flee_spot
# その位置に立てるか(足と頭が通れるブロックで、足元が水や溶岩でない地面、敵から8ブロックより遠い)を返す
# @context 逃げたプレイヤー(調べる位置で)
# @within function test:battle/action/flee_column

execute unless block ~ ~ ~ #test:ai_passable run return 0
execute unless block ~ ~1 ~ #test:ai_passable run return 0
execute if block ~ ~-1 ~ #test:ai_passable run return 0
execute if block ~ ~-1 ~ #test:ai_liquid run return 0
execute if entity @e[tag=enemy,tag=!battle_member,distance=..8,scores={test.status.alive=1}] run return 0
return 1
