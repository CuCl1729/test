#> test:enchant/weapon_damage
# 武器の威力+(attack.player.test.ench.dmg %)を、#damage の6属性に掛ける(test:attack/prepare_damage の最後)
# @within function test:attack/prepare_damage
scoreboard players set #mp_p test.temporary 100
execute store result score #en_v test.temporary run data get storage test: attack.player.test.ench.dmg
scoreboard players operation #mp_p test.temporary += #en_v test.temporary
function test:enchant/weapon_damage_one {type:"fire"}
function test:enchant/weapon_damage_one {type:"water"}
function test:enchant/weapon_damage_one {type:"wood"}
function test:enchant/weapon_damage_one {type:"metal"}
function test:enchant/weapon_damage_one {type:"earth"}
function test:enchant/weapon_damage_one {type:"physics"}
