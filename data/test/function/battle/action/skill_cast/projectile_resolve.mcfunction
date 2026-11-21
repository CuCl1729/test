#> test:battle/action/skill_cast/projectile_resolve
# @e[tag=battle_target] = 決定済みの対象(1体)。選んだタイプ・効果で魔法を組み立てて唱え
# (test:battle/action/skill_cast/apply_projectile)、手番を終える
# @context 詠唱者(手番)
# @within
#   function test:battle/action/skill_cast/projectile
#   function test:battle/ui/target_confirm
#   function test:battle/ui/target_minecart_resolve

function #oh_my_dat:please
execute store result score #cast_ok test.temporary run function test:battle/action/skill_cast/build
execute unless score #cast_ok test.temporary matches 1 run return run function test:battle/action/skill_cast/refused

function test:battle/action/skill_cast/apply_projectile
execute if score #battle_mp_short test.temporary matches 1 run return run function test:battle/action/mp_short

function test:battle/target/clear

function test:battle/turn_end
