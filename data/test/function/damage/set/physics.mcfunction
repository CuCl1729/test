#> test:damage/set/physics
# 物理だけの攻撃を #damage に用意する(攻撃力の #big_p test.temporary %、貫通、会心)
# @context 攻撃する人
# @within
#   function test:battle/action/job_skill/handler/damage_cone
#   function test:job/skill/handler/damage_cone
function test:damage/set/zero
function test:damage/atk_pct {el:"physics"}
scoreboard players operation #damage test.physics_resist.pene = @s test.physics_resist.pene
scoreboard players operation #damage test.def.pene = @s test.def.pene
function test:damage/set/crit
