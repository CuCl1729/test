#> test:battle/action/skill_cast/apply_self
# 組み立て済みの magic.player をそのまま自分に唱える(回復とバフ)。
# 手番の行動(test:battle/action/skill_cast/self)と防具の自動発動(test:equip/proc/cast_battle)の両方で使う。手番は終えない
# @context 詠唱者
# @within
#   function test:battle/action/job_skill/handler/magic
#   function test:battle/action/skill_cast/self
#   function test:battle/action/weapon_skill/fire
#   function test:battle/first_strike/cast
#   function test:equip/proc/cast_battle

# リアルタイム専用の要素(battle:0b)は手番で払う前に拒否する
execute unless function test:magic/battle_allowed run return 0

execute unless function test:battle/action/skill_cast/pay run return 0

# 防具のセット効果(magic_cast)。自己タイプもリアルタイムと同じく詠唱したことになる
execute if entity @s[type=player] run function test:equip/event {event:"magic_cast"}

tellraw @a[distance=..64] ["",{selector:"@s"},{text:" は自分に魔法を唱えた！",color:light_purple}]
function test:magic/effect/amounts
execute if data storage test: magic.player.heal run function test:battle/action/skill_cast/heal_target
execute if data storage test: magic.player.shield run function test:battle/action/skill_cast/shield_target

# 選んだバフを自分に付与する。自己タイプは支援系の効果しか組み合わせられないため振り分けは不要
execute if data storage test: magic.player.buff[0] run data modify storage test: buff_work.pending set from storage test: magic.player.buff
execute if data storage test: magic.player.buff[0] run function test:buff/apply_list
