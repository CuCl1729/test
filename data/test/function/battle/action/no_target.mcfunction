#> test:battle/action/no_target
# 選んだ行動に相手がいない(倒れた味方がいないのに蘇生など)ので、何も使わずに
# 行動の選び直しに戻す(手番は終えない)
# @context 手番のプレイヤー
# @within
#   function test:battle/action/item_use
#   function test:battle/action/job_skill/handler/revive
#   function test:battle/action/job_skill/magic/projectile
#   function test:battle/action/weapon_skill/cast

tellraw @s [{text:"対象がいない",color:gray}]
function test:battle/ui/cleanup
execute if score @s test.settings.battle_ui matches 1 run function test:battle/ui/chat
execute if score @s test.settings.battle_ui matches 2 run function test:battle/ui/item
