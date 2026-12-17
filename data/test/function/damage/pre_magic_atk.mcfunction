#> test:damage/pre_magic_atk
# 威力上昇の見るステータス(攻撃力・最大HP・最大MP・防御) × #magic_atk_rate %(切り捨て)を、選択中の属性の @s test.<属性>_damage に足す
# @context 詠唱者
# @within function test:damage/pre_magic

# 見るステータスは威力上昇の種類(data.magic.atk_id の登録の stat)。atk_id の無い魔法は攻撃力
data modify storage test: magic_atk_work set value {stat:"atk"}
execute if data storage test: magic.player.data.magic.atk_id run function test:damage/pre_magic_atk_stat with storage test: magic.player.data.magic
function test:damage/pre_magic_atk_read with storage test: magic_atk_work
scoreboard players operation #big_p test.temporary = #magic_atk_rate test.temporary
function test:big/mul_pct
scoreboard players operation #magic_atk_bonus test.big.hi = #a test.big.hi
scoreboard players operation #magic_atk_bonus test.big.lo = #a test.big.lo
execute if data storage test: magic.player{effect:["fire"]} run function test:damage/pre_magic_atk_add {el:"fire"}
execute if data storage test: magic.player{effect:["water"]} run function test:damage/pre_magic_atk_add {el:"water"}
execute if data storage test: magic.player{effect:["wood"]} run function test:damage/pre_magic_atk_add {el:"wood"}
execute if data storage test: magic.player{effect:["metal"]} run function test:damage/pre_magic_atk_add {el:"metal"}
execute if data storage test: magic.player{effect:["earth"]} run function test:damage/pre_magic_atk_add {el:"earth"}
