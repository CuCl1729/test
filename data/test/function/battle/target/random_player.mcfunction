#> test:battle/target/random_player
# 同じ戦闘で生きているプレイヤーから1人を乱数(test:rng/roll、キー enemy_target)で選び、rp_pick を付ける。
# 立ち位置で狙われる人が決まらないように、敵の単体の攻撃はこれで相手を選ぶ。いなければ誰にも付けない
# @context 手番の敵
# @within
#   function test:battle/action/attack
#   function test:battle/action/skill_cast/projectile
#   function test:battle/enemy_ai/part/target_one

tag @a remove rp_pick
scoreboard players operation #rp_battle test.battle.id = @s test.battle.id
execute as @a[tag=battle_member,scores={test.status.alive=1}] if score @s test.battle.id = #rp_battle test.battle.id run tag @s add rp_cand
execute store result score #rp_k test.temporary if entity @a[tag=rp_cand]
execute if score #rp_k test.temporary matches 0 run return 0
scoreboard players remove #rp_k test.temporary 1
scoreboard players operation #rp_n test.temporary = #rp_k test.temporary
data modify storage test: rp_work.roll set value {key:"enemy_target",min:0}
execute store result storage test: rp_work.roll.max int 1 run scoreboard players get #rp_n test.temporary
execute store result score #rp_k test.temporary run function test:rng/roll with storage test: rp_work.roll
# デバッグで固定した値が人数を超えても、誰かは狙う
scoreboard players operation #rp_k test.temporary < #rp_n test.temporary
function test:battle/target/random_skip
tag @a[tag=rp_cand,limit=1] add rp_pick
tag @a remove rp_cand
