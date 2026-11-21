#> test:npc/interact_id
# 先にクエストの段階(この NPC と話す・納品)を進め、次に入口の条件から会話を始める
# @context プレイヤー
# @input
#   macro {id}
#       右クリックした NPC
# @within function test:npc/interact

function #oh_my_dat:please
$execute if data storage test: asset.npc.$(id){hooks:1b} run function test:quest/generated/npc/$(id)
function #oh_my_dat:please
$execute if data storage test: asset.npc.$(id){entry:1b} run function test:npc/generated/entry/$(id)
