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
scoreboard players operation #ent_fire test.temporary = #damage test.fire_damage
scoreboard players operation #ent_water test.temporary = #damage test.water_damage
scoreboard players operation #ent_wood test.temporary = #damage test.wood_damage
scoreboard players operation #ent_metal test.temporary = #damage test.metal_damage
scoreboard players operation #ent_earth test.temporary = #damage test.earth_damage
scoreboard players operation #ent_physics test.temporary = #damage test.physics_damage
scoreboard players operation #mp_p test.temporary = #ent_rate test.temporary
function test:enchant/weapon_damage_one {type:"fire"}
function test:enchant/weapon_damage_one {type:"water"}
function test:enchant/weapon_damage_one {type:"wood"}
function test:enchant/weapon_damage_one {type:"metal"}
function test:enchant/weapon_damage_one {type:"earth"}
function test:enchant/weapon_damage_one {type:"physics"}
$function test:$(fn)
scoreboard players operation #damage test.fire_damage = #ent_fire test.temporary
scoreboard players operation #damage test.water_damage = #ent_water test.temporary
scoreboard players operation #damage test.wood_damage = #ent_wood test.temporary
scoreboard players operation #damage test.metal_damage = #ent_metal test.temporary
scoreboard players operation #damage test.earth_damage = #ent_earth test.temporary
scoreboard players operation #damage test.physics_damage = #ent_physics test.temporary
