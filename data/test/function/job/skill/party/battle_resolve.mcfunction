#> test:job/skill/party/battle_resolve
# ターン制の party_buff の相手(同じ戦闘で battle_target の付いたプレイヤー)が決まったとき。スキルを読み直し、
# バフを掛けてクールダウンを始め、手番を終える。スキルが使えなくなっていれば何もせず選び直しへ
# @context 手番のプレイヤー
# @within
#   function test:battle/action/job_skill/handler/party_buff
#   function test:battle/ui/target_confirm
#   function test:battle/ui/target_minecart_resolve
scoreboard players set @s test.battle.pending_target_action 0
data remove entity @n[tag=battle_marker,distance=..64] data.turn.pick_ally
function #oh_my_dat:please
data modify storage test: job_party_work set from storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.pending_party
data remove storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.pending_party
execute unless data storage test: job_party_work.node run return run function test:battle/action/mp_short
function test:job/skill/load_entry with storage test: job_party_work
execute unless data storage test: job_work.skill_entry{kind:"party_buff"} run return run function test:battle/action/mp_short

tellraw @a[distance=..64] ["",{selector:"@s"},{text:" のスキル！",color:gold}]
data modify storage test: buff_work.pending set value [{id:"",stacks:0}]
data modify storage test: buff_work.pending[0].id set from storage test: job_work.skill_entry.params.buff_id
data modify storage test: buff_work.pending[0].stacks set from storage test: job_work.skill_entry.params.stacks
scoreboard players operation #party_battle test.battle.id = @s test.battle.id
function test:buff/from/live
execute as @a[tag=battle_target] if score @s test.battle.id = #party_battle test.battle.id run function test:buff/apply_list
function test:buff/from/end
function test:battle/target/clear
function test:job/skill/cd/start
function test:battle/turn_end
