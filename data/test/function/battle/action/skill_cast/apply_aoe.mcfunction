#> test:battle/action/skill_cast/apply_aoe
# 組み立て済みの magic.player を範囲で唱える。対象選択を挟まず、攻撃効果は敵全員へ、回復効果は
# 味方全員へ適用する(ターン制には実際の飛翔体が無いため、投射と組み合わせた場合もここへ来る)。
# 手番の行動(test:battle/action/skill_cast/aoe)と防具の自動発動(test:equip/proc/cast_battle)の両方で使う。手番は終えない
# @context 詠唱者
# @within
#   function test:battle/action/job_skill/handler/magic
#   function test:battle/action/skill_cast/aoe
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

function test:battle/action/skill_cast/prepare_damage

# 選んだバフ/デバフを敵向け・味方向けに振り分けておく(配布はダメージ・回復の後)
data modify storage test: magic_buff.src set value []
execute if data storage test: magic.player.buff[0] run data modify storage test: magic_buff.src set from storage test: magic.player.buff
function test:magic/buff/prepare

# ダメージを与える魔法かどうかを見て表示を出し分ける。回復だけを選んだ場合に
# 「〇〇に0ダメージ！」を敵の数だけ出さないようにするため
scoreboard players set #has_damage test.temporary 0
execute unless score #damage test.fire_damage.hi matches 0 run scoreboard players set #has_damage test.temporary 1
execute unless score #damage test.fire_damage.lo matches 0 run scoreboard players set #has_damage test.temporary 1
execute unless score #damage test.water_damage.hi matches 0 run scoreboard players set #has_damage test.temporary 1
execute unless score #damage test.water_damage.lo matches 0 run scoreboard players set #has_damage test.temporary 1
execute unless score #damage test.wood_damage.hi matches 0 run scoreboard players set #has_damage test.temporary 1
execute unless score #damage test.wood_damage.lo matches 0 run scoreboard players set #has_damage test.temporary 1
execute unless score #damage test.metal_damage.hi matches 0 run scoreboard players set #has_damage test.temporary 1
execute unless score #damage test.metal_damage.lo matches 0 run scoreboard players set #has_damage test.temporary 1
execute unless score #damage test.earth_damage.hi matches 0 run scoreboard players set #has_damage test.temporary 1
execute unless score #damage test.earth_damage.lo matches 0 run scoreboard players set #has_damage test.temporary 1
execute unless score #damage test.physics_damage.hi matches 0 run scoreboard players set #has_damage test.temporary 1
execute unless score #damage test.physics_damage.lo matches 0 run scoreboard players set #has_damage test.temporary 1

# 表示の出し分けはダメージの有無だけでなくデバフの有無も見る(毒だけを選んだ場合も攻撃扱いにする)。
# ダメージ計算のループ自体は#has_damageで絞ったままにしないと「0ダメージ！」が出てしまう
scoreboard players set #offensive test.temporary 0
execute if score #has_damage test.temporary matches 1 run scoreboard players set #offensive test.temporary 1
execute if data storage test: magic_buff.debuff[0] run scoreboard players set #offensive test.temporary 1

execute if score #offensive test.temporary matches 1 run tellraw @a[distance=..64] ["",{selector:"@s"},{text:" の範囲魔法！",color:light_purple}]
execute if score #offensive test.temporary matches 0 run tellraw @a[distance=..64] ["",{selector:"@s"},{text:" は味方全体に魔法を唱えた",color:light_purple}]

# 当てる相手。呼び出し元が cast_foe / cast_ally を付けていなければ、この戦闘の参加者
execute unless entity @e[tag=cast_foe,limit=1] at @s run tag @e[tag=battle_member,tag=enemy,distance=..64] add cast_foe
execute unless entity @a[tag=cast_ally,limit=1] at @s run tag @a[tag=battle_member,distance=..64] add cast_ally

# 攻撃効果は生存している敵全員へ(詠唱者は一時タグで参照する)
# 付与者の場面(防具の枠の魔法はエンチャントの命中時の効果 data.ench も持つ)
function test:buff/from/live
execute if data storage test: magic.player.data.ench run data modify storage test: buff_from.ench set from storage test: magic.player.data.ench
tag @s add battle_caster
execute if score #has_damage test.temporary matches 1 as @e[tag=cast_foe,scores={test.status.alive=1}] run function test:battle/action/skill_cast/magic_hit
tag @e remove battle_caster

# 回復効果とシールドは生存している味方全員へ(対象ごとに回復量を表示する。量は詠唱者のステータスから)
function test:magic/effect/amounts
execute if data storage test: magic.player.heal at @s as @a[tag=cast_ally,scores={test.status.alive=1}] run function test:battle/action/skill_cast/heal_target
execute if data storage test: magic.player.shield at @s as @a[tag=cast_ally,scores={test.status.alive=1}] run function test:battle/action/skill_cast/shield_target

# デバフは生存している敵全員へ、バフは生存している味方全員へ配る(付与者は詠唱者)
execute if data storage test: magic_buff.debuff[0] run data modify storage test: buff_work.pending set from storage test: magic_buff.debuff
execute if data storage test: magic_buff.debuff[0] as @e[tag=cast_foe,scores={test.status.alive=1}] run function test:buff/apply_list

execute if data storage test: magic_buff.buff[0] run data modify storage test: buff_work.pending set from storage test: magic_buff.buff
execute if data storage test: magic_buff.buff[0] as @a[tag=cast_ally,scores={test.status.alive=1}] run function test:buff/apply_list
function test:buff/from/end
tag @e remove cast_foe
tag @a remove cast_ally

# 蘇生は、回復とバフを配った後に、同じ戦闘で倒れている味方全員へ(起きた人にこの魔法の回復やバフは掛からない)
scoreboard players operation #revive_battle test.battle.id = @s test.battle.id
execute if data storage test: magic.player.revive at @s as @a[tag=battle_member,scores={test.status.alive=0}] if score @s test.battle.id = #revive_battle test.battle.id run function test:status/revive with storage test: magic.player.revive

