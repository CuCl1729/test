#> test:battle/ui/target_select
# 敵が2体以上いる場合のみ呼ばれる想定
# (1体の場合の自動決定は呼び出し元(attack.mcfunction等)で処理済み)
# @context 対象を選ぶプレイヤー(チャット式)
# @within
#   function test:battle/action/attack
#   function test:battle/action/job_skill/handler/party_buff
#   function test:battle/action/job_skill/magic/projectile
#   function test:battle/action/skill_cast/projectile
#   function test:battle/action/weapon_skill/cast

scoreboard players set @s test.battle.target_select 0
scoreboard players enable @s test.battle.target_select

scoreboard players set @e[tag=battle_marker,sort=nearest,limit=1] test.battle.awaiting_target 1

function test:battle/ui/target_display
