#> test:npc/interact
# @context NPC を右クリックしたプレイヤー(test:gather/interact から。対象は tag=gather_target の NPC のインタラクション)
# @within function test:gather/interact

function test:npc/interact_id with entity @n[type=interaction,tag=gather_target] data.npc
