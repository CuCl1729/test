#> test:battle/enemy_ai/part/strike_damage
# 敵の技の #damage を作る: その属性で攻撃力 × power% × その属性の与ダメ倍率。会心なし
# @context 攻撃する敵
# @input
#   macro {element, power}
#       属性・威力(攻撃力の何%)
# @within
#   function test:action_ai/move/strike
#   function test:battle/enemy_ai/part/strike

scoreboard players set #damage test.physics_damage.hi 0
scoreboard players set #damage test.physics_damage.lo 0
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
scoreboard players set #damage test.physics_resist.pene 0
scoreboard players set #damage test.fire_resist.pene 0
scoreboard players set #damage test.water_resist.pene 0
scoreboard players set #damage test.wood_resist.pene 0
scoreboard players set #damage test.metal_resist.pene 0
scoreboard players set #damage test.earth_resist.pene 0

# 攻撃力 × power% × その属性の与ダメ倍率
$scoreboard players set #big_p test.temporary $(power)
$function test:damage/atk_pct {el:"$(element)"}
$scoreboard players operation #big_p test.temporary = @s test.$(element)_damage.bonus
$function test:damage/el_pct {who:"#damage",el:"$(element)"}
$scoreboard players operation #damage test.$(element)_resist.pene = @s test.$(element)_resist.pene
scoreboard players operation #damage test.def.pene = @s test.def.pene
scoreboard players set #damage test.status.crit_rate 0
scoreboard players set #damage test.status.crit_damage 100
