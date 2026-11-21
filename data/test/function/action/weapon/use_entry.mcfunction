#> test:action/weapon/use_entry
# 2つ目以降の技を使うとき、武器から読んだ attack.player の1つ目の技(test.weapon_action と weapon[] の aoe_*)を
# weapon_use.entry の技に差し替える
# @within function test:action/weapon/use
data modify storage test: attack.player.test.weapon_action set from storage test: weapon_use.entry.action
data modify storage test: attack.player.weapon[{type:"aoe_angle"}].value set from storage test: weapon_use.entry.angle
data modify storage test: attack.player.weapon[{type:"aoe_multiplier"}].value set from storage test: weapon_use.entry.multiplier
data modify storage test: attack.player.weapon[{type:"aoe_mp_cost"}].value set from storage test: weapon_use.entry.cost
