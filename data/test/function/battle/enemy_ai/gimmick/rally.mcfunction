#> test:battle/enemy_ai/gimmick/rally
# 同じ戦闘で生きている敵全員(自分も含む)にバフを付ける
# @context 手番の敵
# @input
#   macro {buff, stacks}
#       付けるバフと段数
# @public

tellraw @a[distance=..64] ["",{selector:"@s"},{text:" は仲間を鼓舞した！",color:gold}]

scoreboard players operation #rally_battle test.battle.id = @s test.battle.id
# 付与者は鼓舞した敵(test:buff/apply は受け手自身が付与者になるので、相手に掛ける apply_list を使う)
$data modify storage test: buff_work.pending set value [{id:"$(buff)",stacks:$(stacks)}]
function test:buff/from/live
execute as @e[tag=battle_member,tag=enemy,distance=..64,scores={test.status.alive=1}] if score @s test.battle.id = #rally_battle test.battle.id run function test:buff/apply_list
function test:buff/from/end

function test:battle/turn_end
