#> test:enchant/weapon_damage_one
# @macro type: 属性。#damage test.<type>_damage × #mp_p ÷ 100(#mp_p は呼び出し元が用意し、mul_pct は変えない)
$scoreboard players operation #mp_x test.temporary = #damage test.$(type)_damage
function test:damage/mul_pct
$scoreboard players operation #damage test.$(type)_damage = #mp_x test.temporary
