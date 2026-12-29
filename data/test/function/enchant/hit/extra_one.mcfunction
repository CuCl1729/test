#> test:enchant/hit/extra_one
# 防御と耐性は掛ける(test:damage/def_rate・type_scale。攻撃側の貫通は今の #damage のもの)。会心は掛けない
# @context 相手
# @input
#   macro {type, amount}
#       属性 / amount: ダメージ(内部の値)
# @within function test:enchant/hit/extra_loop
$scoreboard players set #big_x test.temporary $(amount)
function test:big/from_int
$function test:enchant/hit/extra_deal {type:"$(type)"}
