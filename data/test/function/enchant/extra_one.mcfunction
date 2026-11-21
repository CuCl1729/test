#> test:enchant/extra_one
# 防御と耐性は掛ける(test:damage/def_rate・type_scale。攻撃側の貫通は今の #damage のもの)。会心は掛けない
# @context 相手
# @input
#   macro {type, amount}
#       属性 / amount: ダメージ(内部の値)
# @within function test:enchant/extra_loop
$scoreboard players set #victim test.$(type)_damage $(amount)
function test:damage/def_rate
$function test:damage/type_scale {type:"$(type)"}
$scoreboard players operation @s test.status.hp -= #victim test.$(type)_damage
execute if score @s test.status.hp matches ..0 run function test:damage/kill
