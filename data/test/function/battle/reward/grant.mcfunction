#> test:battle/reward/grant
# その敵の報酬(経験値・素材・装備・職業の経験値)を、battle_reward_recipient の付いた
# プレイヤー全員に渡す。ターン制では手番の終わり(test:battle/turn/proc_all)に、戦闘の外では test:battle/reward/field_kill から呼ぶ。
# 素材の個数と装備が落ちるかは、ここで敵1体につき1回だけ抽選する(全員に同じものを渡す。抽選はすべて rng/roll)。
# 受け取る人ごとの処理(test:battle/reward/to_player)は、抽選結果を配るだけ
# @context 倒された敵
# @within
#   function test:battle/reward/field_kill
#   function test:battle/reward/flush
#   function test:battle/turn/proc_all

tag @s remove battle_reward_pending

# クエストの討伐の段階(@s = 倒した敵、受け取る人は tag=battle_reward_recipient)
function test:quest/generated/kill

execute store result score #reward test.temporary run scoreboard players get @s test.status.exp
# バニラの経験値(得点の無い敵は0)
execute store result storage test: battle.temporary.vanilla_exp int 1 run scoreboard players get @s test.vanilla_exp

# 敵のレベル(レベルが入る前の敵は1)。素材の個数(#drop_lv)と装備のレア度(battle.temporary.level)が使う
execute store result score #drop_lv test.temporary run scoreboard players get @s test.enemy.level
execute unless score #drop_lv test.temporary matches 1.. run scoreboard players set #drop_lv test.temporary 1
execute store result storage test: battle.temporary.level int 1 run scoreboard players get #drop_lv test.temporary

# 前の敵の結果が残らないよう、先に空にする
data modify storage test: battle.temporary.material_hits set value []
data modify storage test: battle.temporary.equip_hits set value []
function test:item/material/roll_drops
function test:equip/drop/roll_all
function test:battle/reward/drop_log

execute as @a[tag=battle_reward_recipient] run function test:battle/reward/to_player
