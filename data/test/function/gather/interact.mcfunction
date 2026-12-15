#> test:gather/interact
# 近くの採取ポイントのうち、
# interaction のデータ(押した人のUUID)が自分のものを探して採る(test:gather/take)。
# 処理したポイントの interaction のデータは消して、同じ押し下げを2回処理しないようにする
# @context interaction を右クリックしたプレイヤー(進捗 test:trigger/gather から)
# @within advancement test:trigger/gather

advancement revoke @s only test:trigger/gather
data modify storage test: gather_work.uuid set from entity @s UUID
execute as @e[type=interaction,tag=gather_point,distance=..8] if data entity @s interaction run function test:gather/match
execute if entity @e[type=interaction,tag=gather_target,limit=1] run function test:gather/take
tag @e[type=interaction,tag=gather_target] remove gather_target

# 魔法作物(右クリックで収穫か残り時間)
execute as @e[type=interaction,tag=magic_crop,distance=..8] if data entity @s interaction run function test:gather/match
execute if entity @e[type=interaction,tag=gather_target,limit=1] run function test:farm/harvest
tag @e[type=interaction,tag=gather_target] remove gather_target

# NPC(右クリックで、クエストの段階を進めてから会話を始める)
execute as @e[type=interaction,tag=npc_i,distance=..8] if data entity @s interaction run function test:gather/match
execute if entity @e[type=interaction,tag=gather_target,limit=1] run function test:npc/interact
tag @e[type=interaction,tag=gather_target] remove gather_target

# 魔法台(右クリックで作成の画面を開く)
execute as @e[type=interaction,tag=magic_table_i,distance=..8] if data entity @s interaction run function test:gather/match
execute if entity @e[type=interaction,tag=gather_target,limit=1] run function test:magic/table/open
tag @e[type=interaction,tag=gather_target] remove gather_target
