#> test:battle/action/skill_cast/self
# 選んだタイプ・効果で魔法を組み立て、自分に唱えて(test:battle/action/skill_cast/apply_self)手番を終える
# @context 詠唱者(手番)
# @within function test:battle/ui/skill_cast_dispatch

function #oh_my_dat:please
execute store result score #cast_ok test.temporary run function test:battle/action/skill_cast/build
execute unless score #cast_ok test.temporary matches 1 run return run function test:battle/action/skill_cast/refused

function test:battle/action/skill_cast/apply_self
execute if score #battle_mp_short test.temporary matches 1 run return run function test:battle/action/mp_short

function test:battle/turn_end
