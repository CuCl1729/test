#> test:talk/press_go
# @context プレイヤー
# @input
#   macro {i, npc}
#       押された選択肢の番号と、話している NPC
# @within function test:talk/press

$execute unless entity @e[type=interaction,tag=npc_i,tag=npc.$(npc),distance=..8] run return run function test:talk/end
execute if data storage test: talk_work.p{i:0} run return run function test:talk/skip
$execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.talk.opts.o$(i) run return 0
$data modify storage test: talk_work.p.node set from storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.talk.opts.o$(i)
function test:talk/goto with storage test: talk_work.p

