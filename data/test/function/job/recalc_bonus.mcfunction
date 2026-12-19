#> test:job/recalc_bonus
# 解放済みの全職業のgrowth×現在レベルと、取得済みのパッシブ
# (stat_bonus)を合算して test.job_bonus.<stat> をゼロから組み立て直す(test.buff.<stat>と同じくstatus/updateの最後で
# 加算される)。毎回ゼロからなので何度呼んでも重ならない。実効ステータスまで直すときは test:job/refresh_bonus
# @context 対象プレイヤー(please実行済みであること)
# @within
#   function test:init/player
#   function test:job/grant_exp_all
#   function test:job/refresh_bonus
#   function test:job/unlock

scoreboard players set @s test.job_bonus.atk.hi 0
scoreboard players set @s test.job_bonus.atk.lo 0
scoreboard players set @s test.job_bonus.def.hi 0
scoreboard players set @s test.job_bonus.def.lo 0
scoreboard players set @s test.job_bonus.hp_max.hi 0
scoreboard players set @s test.job_bonus.hp_max.lo 0
scoreboard players set @s test.job_bonus.mp_max.hi 0
scoreboard players set @s test.job_bonus.mp_max.lo 0
scoreboard players set @s test.job_bonus.crit_rate 0
scoreboard players set @s test.job_bonus.crit_damage 0
scoreboard players set @s test.job_bonus.effect_damage 0
scoreboard players set @s test.job_bonus.magic_efficiency 0
scoreboard players set @s test.job_bonus.divergence 0
scoreboard players set @s test.job_bonus.hp_regene.hi 0
scoreboard players set @s test.job_bonus.hp_regene.lo 0
scoreboard players set @s test.job_bonus.mp_regene.hi 0
scoreboard players set @s test.job_bonus.mp_regene.lo 0

# ユニークスキルの効果もゼロから(取得済みのものを test:job/skill/passive/<種類> が立て直す)
scoreboard players set @s test.job.split 0
scoreboard players set @s test.job.blood_rate 0
data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.job.scales set value []
tag @s remove job_stat_scale
scoreboard players set @s test.aura.give.crit_damage 0
scoreboard players set @s test.aura.give.effect_damage 0
tag @s remove job_aura
tag @s remove job_zero.atk
tag @s remove job_zero.def
tag @s remove job_zero.hp_max
tag @s remove job_zero.mp_max
tag @s remove job_zero.crit_rate
tag @s remove job_zero.crit_damage
tag @s remove job_zero.effect_damage
tag @s remove job_zero.magic_efficiency
tag @s remove job_zero.divergence
tag @s remove job_zero.hp_regene
tag @s remove job_zero.mp_regene

data modify storage test: job_work.recalc_queue set from storage test: asset.job.jobs

function test:job/recalc_bonus_loop
