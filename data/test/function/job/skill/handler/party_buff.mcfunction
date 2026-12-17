#> test:job/skill/handler/party_buff
# 味方にバフを掛ける。target all: 半径内の倒れていないプレイヤー全員(自分も)。
# target one: 半径内で見ている味方1人。いなければ使わない(クールダウンも始まらない)
# @context 使うプレイヤー
# @input
#   macro {buff_id, stacks, radius, target}
#       target: one | all
# @within function test:job/skill/dispatch
$data modify storage test: buff_work.pending set value [{id:"$(buff_id)",stacks:$(stacks)}]
tag @a remove party_pick
$execute if data storage test: job_work.skill_entry.params{target:"all"} run tag @a[distance=..$(radius),scores={test.status.alive=1},tag=!downed] add party_pick
$execute if data storage test: job_work.skill_entry.params{target:"one"} run function test:job/skill/party/look {radius:$(radius)}
execute unless entity @a[tag=party_pick] run return run tellraw @s [{text:"対象がいない",color:gray}]
function test:buff/from/live
execute as @a[tag=party_pick] run function test:buff/apply_list
function test:buff/from/end
tag @a remove party_pick
function test:job/skill/cd/start
