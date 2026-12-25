#> test:enchant/weapon/damage_one
# #damage test.<type>_damage × #mp_p ÷ 100(#mp_p は呼び出し元が用意する)
# @input
#   macro {type}
#       属性
# @public
scoreboard players operation #big_p test.temporary = #mp_p test.temporary
$function test:damage/el_pct {who:"#damage",el:"$(type)"}
