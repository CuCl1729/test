#> test:job/skill/handler/damage_cone
# このスキルのparamsがそのままmacro展開されている。攻撃力を基準に物理ダメージを組み立て、
# 扇状範囲へ当てる(test:action/weapon/useと同じ流れ)。武器固有の属性ダメージ式(damage/pre_attack)は
# 装備武器のdamageコンポーネントに依存するため使わず、通常攻撃(battle/action/attack_resolve)と
# 同じ「atk×倍率」の単純な式を職業レベル由来の火力として使う
# @context 発動するプレイヤー(職業スキル、リアルタイム)
# @input
#   macro {angle, multiplier, mp_cost, reach}
# @within function test:job/skill/dispatch

function test:status/update {status:"atk"}
function test:status/update {status:"crit_rate"}
function test:status/update {status:"crit_damage"}

$scoreboard players set #mp_cost test.job.work $(mp_cost)

scoreboard players operation #big_x test.temporary = #mp_cost test.job.work
execute store result score #skill_sufficient test.temporary run function test:status/mp/spend
execute if score #skill_sufficient test.temporary matches 0 run function test:status/mp/short
execute if score #skill_sufficient test.temporary matches 0 run return 0

scoreboard players set #damage test.fire_damage.hi 0
scoreboard players set #damage test.fire_damage.lo 0
scoreboard players set #damage test.water_damage.hi 0
scoreboard players set #damage test.water_damage.lo 0
scoreboard players set #damage test.wood_damage.hi 0
scoreboard players set #damage test.wood_damage.lo 0
scoreboard players set #damage test.metal_damage.hi 0
scoreboard players set #damage test.metal_damage.lo 0
scoreboard players set #damage test.earth_damage.hi 0
scoreboard players set #damage test.earth_damage.lo 0

$scoreboard players set #big_p test.temporary $(multiplier)
function test:damage/atk_pct {el:"physics"}

scoreboard players set #damage test.def.pene 0
scoreboard players operation #damage test.def.pene = @s test.def.pene
scoreboard players set #damage test.physics_resist.pene 0
scoreboard players operation #damage test.physics_resist.pene = @s test.physics_resist.pene

scoreboard players operation #damage test.status.crit_rate = @s test.status.crit_rate
scoreboard players operation #damage test.status.crit_damage = @s test.status.crit_damage
scoreboard players operation #damage test.status.crit_damage /= #100 test.constant

$scoreboard players set #aoe_half_angle test.temporary $(angle)
scoreboard players operation #aoe_half_angle test.temporary /= #2 test.constant
$scoreboard players set #aoe_reach test.temporary $(reach)

function test:scan/aoe/
function test:job/skill/cd/start
