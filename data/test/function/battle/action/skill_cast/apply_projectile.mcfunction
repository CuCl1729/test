#> test:battle/action/skill_cast/apply_projectile
# @e[tag=battle_target] = 決定済みの対象(1体)。組み立て済みの magic.player で魔法ダメージを与え、
# 選んだデバフを付ける。手番の行動(projectile_resolve)と防具の自動発動(test:equip/proc/cast_battle)の両方で使う。
# 手番は終えず、対象のタグも外さない(呼び出し元が行う)
# @context 詠唱者
# @within
#   function test:battle/action/job_skill/magic/resolve
#   function test:battle/action/skill_cast/projectile_resolve
#   function test:battle/action/weapon_skill/fire
#   function test:battle/first_strike/cast
#   function test:equip/proc/cast_battle_projectile

# リアルタイム専用の要素(battle:0b)は払う前に拒否する
execute unless function test:magic/battle_allowed run return 0

# 対象は同じ戦闘のものだけ(他のアリーナで選択中の敵を巻き込まない)
execute store result score #has_target test.temporary run function test:battle/target/exists
execute if score #has_target test.temporary matches 0 run return 0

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

# 対象ごとにダメージ計算とメッセージ表示を行う(詠唱者は一時タグで参照する)
# 付与者の場面(防具の枠の魔法はエンチャントの命中時の効果 data.ench も持つ)
function test:buff/from/live
execute if data storage test: magic.player.data.ench run data modify storage test: buff_from.ench set from storage test: magic.player.data.ench
tag @s add battle_caster
scoreboard players operation #target_battle test.battle.id = @s test.battle.id
# 範囲+: 狙った相手に近い敵にも当てる
execute if data storage test: magic.player.data.ench.targets unless data storage test: magic.player.data.ench{targets:0} run function test:enchant/battle_targets with storage test: magic.player.data.ench
execute as @e[tag=battle_target] if score @s test.battle.id = #target_battle test.battle.id run function test:enchant/battle_target_hit {fn:"battle/action/skill_cast/magic_hit"}
tag @e remove battle_caster

# 選んだデバフを対象へ付与する(投射タイプは攻撃系の効果しか組み合わせられないため味方向けは出てこない)
data modify storage test: magic_buff.src set value []
execute if data storage test: magic.player.buff[0] run data modify storage test: magic_buff.src set from storage test: magic.player.buff
function test:magic/buff/prepare
execute if data storage test: magic_buff.debuff[0] run data modify storage test: buff_work.pending set from storage test: magic_buff.debuff
execute if data storage test: magic_buff.debuff[0] as @e[tag=battle_target,scores={test.status.alive=1}] if score @s test.battle.id = #target_battle test.battle.id run function test:buff/apply_list
# 分裂弾(大魔導士): ランダムな敵へ追加で当てる
execute if score @s test.job.split matches 1.. run function test:battle/action/skill_cast/split_hits
# 連鎖: まだ当たっていない敵へ跳ねる
execute if data storage test: magic.player.arc run function test:battle/action/skill_cast/arc_hits
function test:buff/from/end
tag @e remove ench_extra
