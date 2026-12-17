#> test:job/skill/cd/start
# 職業スキル(job_work.skill_entry)の params に cooldown_sec があれば、使えるようになる時を覚える。
# リアルタイムはゲーム内時刻(tick)、ターン制は自分の手番の回数(10秒を1ターン、切り上げ。使った手番の次から数える)。
# スキルが効いたときだけハンドラが呼ぶ
# @context 使ったプレイヤー
# @within
#   function test:battle/**
#   function test:job/**
execute unless data storage test: job_work.skill_entry.params.cooldown_sec run return 0
function #oh_my_dat:please
execute store result score #cd_len test.job.work run data get storage test: job_work.skill_entry.params.cooldown_sec
execute if score @s test.battle.id matches 1.. run scoreboard players add #cd_len test.job.work 9
execute if score @s test.battle.id matches 1.. run scoreboard players operation #cd_len test.job.work /= #10 test.constant
execute if score @s test.battle.id matches 1.. run scoreboard players add #cd_len test.job.work 1
execute if score @s test.battle.id matches 1.. run scoreboard players operation #cd_len test.job.work += @s test.job.turns
execute unless score @s test.battle.id matches 1.. run scoreboard players operation #cd_len test.job.work *= #20 test.constant
execute unless score @s test.battle.id matches 1.. store result score #cd_now test.job.work run time query gametime
execute unless score @s test.battle.id matches 1.. run scoreboard players operation #cd_len test.job.work += #cd_now test.job.work
function test:job/skill/cd/start_at with storage test: job_work.skill_entry
