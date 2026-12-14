#> test:enchant/extra_one
# 防御と耐性は掛ける(test:damage/def_rate・type_scale。攻撃側の貫通は今の #damage のもの)。会心は掛けない
# @context 相手
# @input
#   macro {type, amount}
#       属性 / amount: ダメージ(内部の値)
# @within function test:enchant/extra_loop
$scoreboard players set #big_x test.temporary $(amount)
function test:big/from_int
$scoreboard players operation #victim test.$(type)_damage.hi = #a test.big.hi
$scoreboard players operation #victim test.$(type)_damage.lo = #a test.big.lo
function test:damage/def_rate
$function test:damage/type_scale {type:"$(type)"}
# HPはまだ32bitなので、ダメージを32bitにして引く
$scoreboard players operation #a test.big.hi = #victim test.$(type)_damage.hi
$scoreboard players operation #a test.big.lo = #victim test.$(type)_damage.lo
execute store result score #dmg_i test.temporary run function test:big/to_int
scoreboard players operation @s test.status.hp -= #dmg_i test.temporary
function test:status/hp/sync
execute if score @s test.status.alive matches 0 run function test:damage/kill
