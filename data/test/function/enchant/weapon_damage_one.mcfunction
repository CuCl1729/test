#> test:enchant/weapon_damage_one
# #damage test.<type>_damage × #mp_p ÷ 100(#mp_p は呼び出し元が用意し、mul_pct は変えない)
# @input
#   macro {type}
#       属性
# @within
#   function test:battle/action/weapon_skill/fire
#   function test:enchant/battle_target_hit
#   function test:enchant/weapon_damage
$scoreboard players operation #mp_x test.temporary = #damage test.$(type)_damage
function test:damage/mul_pct
$scoreboard players operation #damage test.$(type)_damage = #mp_x test.temporary
