#> test:enchant/weapon/damage
# 武器の威力+(attack.player.test.ench.dmg %)を、#damage の6属性に掛ける(test:attack/prepare_damage の最後)
# @within function test:attack/prepare_damage
scoreboard players set #big_p test.temporary 100
execute store result score #en_v test.temporary run data get storage test: attack.player.test.ench.dmg
scoreboard players operation #big_p test.temporary += #en_v test.temporary
function test:damage/set/scale {who:"#damage"}
