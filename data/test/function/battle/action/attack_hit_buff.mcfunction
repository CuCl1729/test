#> test:battle/action/attack_hit_buff
# 攻撃者は一時タグbattle_attackerで参照する
# 攻撃者が「命中時に付与するバフ」を持っていれば対象へ付与する
#
# 1件の形は魔法側と同じ {id:"poison",stacks:1,chance:50}(chanceは省略可=必ず付与)。
# 確率判定はtest:buff/apply_queue_entryが行うので、ここは一覧を渡すだけでよい
# @context ダメージを受けた対象
# @within
#   function test:action_ai/hit
#   function test:battle/action/attack_hit
#   function test:battle/action/job_skill/hit_one
#   function test:battle/action/skill_cast/magic_hit

# 倒した相手に付けても意味がないので、生きている場合だけ
execute unless entity @s[scores={test.status.alive=1}] run return 0

data modify storage test: buff_work.pending set value []

# 敵はエンティティのカスタムNBT(data.buff_on_hit)に持つ。
# 持っていなければコピーが失敗して空リストのままになる
execute if entity @e[tag=battle_attacker,limit=1,type=!player] run data modify storage test: buff_work.pending set from entity @e[tag=battle_attacker,limit=1,type=!player] data.buff_on_hit

# プレイヤーは武器のcustom_dataに持つが、アイテム式UIではメインハンドが行動アイテムに
# 入れ替わっているため直接は読めない。手番開始時に控えておいたものを使う(battle/turn_start_player)
execute if entity @e[tag=battle_attacker,limit=1,type=player] run data modify storage test: buff_work.pending set from entity @n[tag=battle_marker,distance=..64] data.turn.actor_weapon.buff_on_hit

function test:buff/from/push
execute as @e[tag=battle_attacker,limit=1] run function test:buff/from/set
execute if data storage test: buff_work.pending[0] run function test:buff/apply_list
function test:buff/from/end

# 攻撃したのがプレイヤーなら、その防具のセット効果(attack_hit)
tag @s add equip_event_target
execute as @a[tag=battle_attacker,limit=1] run function test:equip/event {event:"attack_hit"}
tag @s remove equip_event_target
