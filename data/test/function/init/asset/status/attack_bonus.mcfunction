#> test:init/asset/status/attack_bonus
# @within
#   function test:damage/migrate_attack_bonus
#   function test:init/asset/status/vanilla
scoreboard players set @s test.fire_damage.bonus 100
scoreboard players set @s test.water_damage.bonus 100
scoreboard players set @s test.wood_damage.bonus 100
scoreboard players set @s test.metal_damage.bonus 100
scoreboard players set @s test.earth_damage.bonus 100
scoreboard players set @s test.physics_damage.bonus 100
tag @s add attack_bonus_split
