#> test:quest/hit/talk
# @context NPC に話しかけたプレイヤー(oh_my_dat は @s を指している)
# @input
#   macro {id, stage, need}
#       別の NPC と話す段階(会話の前に進む)
# @within function test:quest/generated/npc/elder

$function test:quest/hit/hit {id:"$(id)",stage:$(stage),need:$(need),add:1}
