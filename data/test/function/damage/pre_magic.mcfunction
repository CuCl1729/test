#> test:damage/pre_magic
# 戦闘中のアイテム式UIでは計算し直さない(test:status/refresh)
# @within function test:magic/prepare_damage
function test:status/refresh {status:"atk"}
function test:status/refresh {status:"hp_max"}
function test:status/refresh {status:"def"}

scoreboard players reset @s test.fire_damage
scoreboard players reset @s test.water_damage
scoreboard players reset @s test.wood_damage
scoreboard players reset @s test.metal_damage
scoreboard players reset @s test.earth_damage
scoreboard players reset @s test.physics_damage

execute store result score #multiplier test.temporary run data get storage test: magic.player.data.magic.fire.atk
scoreboard players operation #damage test.fire_damage = @s test.status.atk
scoreboard players operation #damage test.fire_damage *= #multiplier test.temporary
scoreboard players operation #damage test.fire_damage /= #100 test.constant


execute store result score #multiplier test.temporary run data get storage test: magic.player.data.magic.fire.hp_max
scoreboard players operation #damage test.temporary = @s test.status.hp_max
scoreboard players operation #damage test.temporary *= #multiplier test.temporary
scoreboard players operation #damage test.temporary /= #100 test.constant
scoreboard players operation #damage test.fire_damage += #damage test.temporary

execute store result score #multiplier test.temporary run data get storage test: magic.player.data.magic.fire.def
scoreboard players operation #damage test.temporary = @s test.status.def
scoreboard players operation #damage test.temporary *= #multiplier test.temporary
scoreboard players operation #damage test.temporary /= #100 test.constant
scoreboard players operation #damage test.fire_damage += #damage test.temporary

execute store result score #damage test.temporary run data get storage test: magic.player.data.magic.fire.base
scoreboard players operation #damage test.fire_damage += #damage test.temporary

scoreboard players operation @s test.fire_damage = #damage test.fire_damage

execute store result score #multiplier test.temporary run data get storage test: magic.player.data.magic.water.atk
scoreboard players operation #damage test.water_damage = @s test.status.atk
scoreboard players operation #damage test.water_damage *= #multiplier test.temporary
scoreboard players operation #damage test.water_damage /= #100 test.constant

execute store result score #multiplier test.temporary run data get storage test: magic.player.data.magic.water.hp_max
scoreboard players operation #damage test.temporary = @s test.status.hp_max
scoreboard players operation #damage test.temporary *= #multiplier test.temporary
scoreboard players operation #damage test.temporary /= #100 test.constant
scoreboard players operation #damage test.water_damage += #damage test.temporary

execute store result score #multiplier test.temporary run data get storage test: magic.player.data.magic.water.def
scoreboard players operation #damage test.temporary = @s test.status.def
scoreboard players operation #damage test.temporary *= #multiplier test.temporary
scoreboard players operation #damage test.temporary /= #100 test.constant
scoreboard players operation #damage test.water_damage += #damage test.temporary

execute store result score #damage test.temporary run data get storage test: magic.player.data.magic.water.base
scoreboard players operation #damage test.water_damage += #damage test.temporary

scoreboard players operation @s test.water_damage = #damage test.water_damage

execute store result score #multiplier test.temporary run data get storage test: magic.player.data.magic.wood.atk
scoreboard players operation #damage test.wood_damage = @s test.status.atk
scoreboard players operation #damage test.wood_damage *= #multiplier test.temporary
scoreboard players operation #damage test.wood_damage /= #100 test.constant

execute store result score #multiplier test.temporary run data get storage test: magic.player.data.magic.wood.hp_max
scoreboard players operation #damage test.temporary = @s test.status.hp_max
scoreboard players operation #damage test.temporary *= #multiplier test.temporary
scoreboard players operation #damage test.temporary /= #100 test.constant
scoreboard players operation #damage test.wood_damage += #damage test.temporary

execute store result score #multiplier test.temporary run data get storage test: magic.player.data.magic.wood.def
scoreboard players operation #damage test.temporary = @s test.status.def
scoreboard players operation #damage test.temporary *= #multiplier test.temporary
scoreboard players operation #damage test.temporary /= #100 test.constant
scoreboard players operation #damage test.wood_damage += #damage test.temporary

execute store result score #damage test.temporary run data get storage test: magic.player.data.magic.wood.base
scoreboard players operation #damage test.wood_damage += #damage test.temporary

scoreboard players operation @s test.wood_damage = #damage test.wood_damage

execute store result score #multiplier test.temporary run data get storage test: magic.player.data.magic.metal.atk
scoreboard players operation #damage test.metal_damage = @s test.status.atk
scoreboard players operation #damage test.metal_damage *= #multiplier test.temporary
scoreboard players operation #damage test.metal_damage /= #100 test.constant

execute store result score #multiplier test.temporary run data get storage test: magic.player.data.magic.metal.hp_max
scoreboard players operation #damage test.temporary = @s test.status.hp_max
scoreboard players operation #damage test.temporary *= #multiplier test.temporary
scoreboard players operation #damage test.temporary /= #100 test.constant
scoreboard players operation #damage test.metal_damage += #damage test.temporary

execute store result score #multiplier test.temporary run data get storage test: magic.player.data.magic.metal.def
scoreboard players operation #damage test.temporary = @s test.status.def
scoreboard players operation #damage test.temporary *= #multiplier test.temporary
scoreboard players operation #damage test.temporary /= #100 test.constant
scoreboard players operation #damage test.metal_damage += #damage test.temporary

execute store result score #damage test.temporary run data get storage test: magic.player.data.magic.metal.base
scoreboard players operation #damage test.metal_damage += #damage test.temporary

scoreboard players operation @s test.metal_damage = #damage test.metal_damage

execute store result score #multiplier test.temporary run data get storage test: magic.player.data.magic.earth.atk
scoreboard players operation #damage test.earth_damage = @s test.status.atk
scoreboard players operation #damage test.earth_damage *= #multiplier test.temporary
scoreboard players operation #damage test.earth_damage /= #100 test.constant

execute store result score #multiplier test.temporary run data get storage test: magic.player.data.magic.earth.hp_max
scoreboard players operation #damage test.temporary = @s test.status.hp_max
scoreboard players operation #damage test.temporary *= #multiplier test.temporary
scoreboard players operation #damage test.temporary /= #100 test.constant
scoreboard players operation #damage test.earth_damage += #damage test.temporary

execute store result score #multiplier test.temporary run data get storage test: magic.player.data.magic.earth.def
scoreboard players operation #damage test.temporary = @s test.status.def
scoreboard players operation #damage test.temporary *= #multiplier test.temporary
scoreboard players operation #damage test.temporary /= #100 test.constant
scoreboard players operation #damage test.earth_damage += #damage test.temporary

execute store result score #damage test.temporary run data get storage test: magic.player.data.magic.earth.base
scoreboard players operation #damage test.earth_damage += #damage test.temporary

scoreboard players operation @s test.earth_damage = #damage test.earth_damage

# 属性を選ばない威力上昇(magic.loot.status.data.magic.atk)。選択中の属性(magic.player.effect)
# にのみ加算する。未選択なら対応するダメージそのものが発生しない(神秘なしの属性にダメージを作らない)
scoreboard players set #magic_atk_rate test.temporary 0
execute store result score #magic_atk_rate test.temporary run data get storage test: magic.player.data.magic.atk
scoreboard players operation #magic_atk_bonus test.temporary = @s test.status.atk
scoreboard players operation #magic_atk_bonus test.temporary *= #magic_atk_rate test.temporary
scoreboard players operation #magic_atk_bonus test.temporary /= #100 test.constant

execute if data storage test: magic.player{effect:["fire"]} run scoreboard players operation @s test.fire_damage += #magic_atk_bonus test.temporary
execute if data storage test: magic.player{effect:["water"]} run scoreboard players operation @s test.water_damage += #magic_atk_bonus test.temporary
execute if data storage test: magic.player{effect:["wood"]} run scoreboard players operation @s test.wood_damage += #magic_atk_bonus test.temporary
execute if data storage test: magic.player{effect:["metal"]} run scoreboard players operation @s test.metal_damage += #magic_atk_bonus test.temporary
execute if data storage test: magic.player{effect:["earth"]} run scoreboard players operation @s test.earth_damage += #magic_atk_bonus test.temporary

scoreboard players operation @s test.fire_damage *= #spell_multiplier test.temporary
scoreboard players operation @s test.fire_damage /= #100 test.constant

scoreboard players operation @s test.water_damage *= #spell_multiplier test.temporary
scoreboard players operation @s test.water_damage /= #100 test.constant

scoreboard players operation @s test.wood_damage *= #spell_multiplier test.temporary
scoreboard players operation @s test.wood_damage /= #100 test.constant

scoreboard players operation @s test.metal_damage *= #spell_multiplier test.temporary
scoreboard players operation @s test.metal_damage /= #100 test.constant

scoreboard players operation @s test.earth_damage *= #spell_multiplier test.temporary
scoreboard players operation @s test.earth_damage /= #100 test.constant
