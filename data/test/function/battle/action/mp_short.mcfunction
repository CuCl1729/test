#> test:battle/action/mp_short
# 選んだスキルのMPが足りなかったので、手番を使わずに行動の選び直しに戻す
# (「MPが足りません」は払う側が出してある。戻し方は test:battle/action/skill_cast/refused と同じ)
# @context 手番のプレイヤー
# @within
#   function test:battle/action/job_skill/handler/damage_cone
#   function test:battle/action/job_skill/handler/magic
#   function test:battle/action/job_skill/handler/revive
#   function test:battle/action/job_skill/magic/resolve
#   function test:battle/action/skill_cast/aoe
#   function test:battle/action/skill_cast/projectile_resolve
#   function test:battle/action/skill_cast/self
#   function test:battle/action/weapon_skill/fire
function test:battle/ui/cleanup
execute if score @s test.settings.battle_ui matches 1 run function test:battle/ui/chat
execute if score @s test.settings.battle_ui matches 2 run function test:battle/ui/item
