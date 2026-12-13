#> test:enchant/battle_target_hit
# 範囲+ で増えた相手(ench_extra)には、#damage の6属性を #ent_rate % にしてから当て、あとで戻す
# @context ターン制の戦闘で当てる相手
# @input
#   macro {fn}
#       1体ぶんの当てる関数(test: を省く)
# @within
#   function test:battle/action/attack_resolve
#   function test:battle/action/skill_cast/apply_projectile
$execute unless entity @s[tag=ench_extra] run return run function test:$(fn)
scoreboard players operation #ent_fire test.big.hi = #damage test.fire_damage.hi
scoreboard players operation #ent_fire test.big.lo = #damage test.fire_damage.lo
scoreboard players operation #ent_water test.big.hi = #damage test.water_damage.hi
scoreboard players operation #ent_water test.big.lo = #damage test.water_damage.lo
scoreboard players operation #ent_wood test.big.hi = #damage test.wood_damage.hi
scoreboard players operation #ent_wood test.big.lo = #damage test.wood_damage.lo
scoreboard players operation #ent_metal test.big.hi = #damage test.metal_damage.hi
scoreboard players operation #ent_metal test.big.lo = #damage test.metal_damage.lo
scoreboard players operation #ent_earth test.big.hi = #damage test.earth_damage.hi
scoreboard players operation #ent_earth test.big.lo = #damage test.earth_damage.lo
scoreboard players operation #ent_physics test.big.hi = #damage test.physics_damage.hi
scoreboard players operation #ent_physics test.big.lo = #damage test.physics_damage.lo
scoreboard players operation #mp_p test.temporary = #ent_rate test.temporary
function test:enchant/weapon_damage_one {type:"fire"}
function test:enchant/weapon_damage_one {type:"water"}
function test:enchant/weapon_damage_one {type:"wood"}
function test:enchant/weapon_damage_one {type:"metal"}
function test:enchant/weapon_damage_one {type:"earth"}
function test:enchant/weapon_damage_one {type:"physics"}
$function test:$(fn)
scoreboard players operation #damage test.fire_damage.hi = #ent_fire test.big.hi
scoreboard players operation #damage test.fire_damage.lo = #ent_fire test.big.lo
scoreboard players operation #damage test.water_damage.hi = #ent_water test.big.hi
scoreboard players operation #damage test.water_damage.lo = #ent_water test.big.lo
scoreboard players operation #damage test.wood_damage.hi = #ent_wood test.big.hi
scoreboard players operation #damage test.wood_damage.lo = #ent_wood test.big.lo
scoreboard players operation #damage test.metal_damage.hi = #ent_metal test.big.hi
scoreboard players operation #damage test.metal_damage.lo = #ent_metal test.big.lo
scoreboard players operation #damage test.earth_damage.hi = #ent_earth test.big.hi
scoreboard players operation #damage test.earth_damage.lo = #ent_earth test.big.lo
scoreboard players operation #damage test.physics_damage.hi = #ent_physics test.big.hi
scoreboard players operation #damage test.physics_damage.lo = #ent_physics test.big.lo
