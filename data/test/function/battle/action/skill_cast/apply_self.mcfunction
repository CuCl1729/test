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

# 消費MP(反動・魔導掌握込み)はリアルタイムと同じ test:magic/pay で払う
scoreboard players set #skill_sufficient test.temporary 0
execute unless data storage test: magic.player{prepaid:1b} store result score #skill_sufficient test.temporary run function test:magic/pay
# 武器の技はその技のMPを先に払ってある(test:battle/action/weapon_skill/cast)
execute if data storage test: magic.player{prepaid:1b} run scoreboard players set #skill_sufficient test.temporary 1
# MP不足を呼び出し元に知らせる(#battle_mp_short。メニューから選んだものは手番を使わずに選び直す)
scoreboard players set #battle_mp_short test.temporary 0
execute if score #skill_sufficient test.temporary matches 0 run scoreboard players set #battle_mp_short test.temporary 1
execute if score #skill_sufficient test.temporary matches 0 run return run function test:status/mp/short

# 防具のセット効果(magic_cast)。自己タイプもリアルタイムと同じく詠唱したことになる
execute if entity @s[type=player] run function test:equip/event {event:"magic_cast"}

tellraw @a[distance=..64] ["",{selector:"@s"},{text:" は自分に魔法を唱えた！",color:light_purple}]
function test:magic/effect/amounts
execute if data storage test: magic.player.heal run function test:battle/action/skill_cast/heal_target
execute if data storage test: magic.player.shield run function test:battle/action/skill_cast/shield_target

# 選んだバフを自分に付与する。自己タイプは支援系の効果しか組み合わせられないため振り分けは不要
execute if data storage test: magic.player.buff[0] run data modify storage test: buff_work.pending set from storage test: magic.player.buff
execute if data storage test: magic.player.buff[0] run function test:buff/apply_list
