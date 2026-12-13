#> test:damage/apply_type
#
# 指定した属性(type)について、抵抗力・ダメージ増加率・防御係数を適用し、
# 対象のHPを減算する。damage/ から属性ごとに呼び出される。
# @input
#   macro {type}
#       fire | water | wood | metal | earth | physics
# @within function test:damage/

# 0 は何を掛けても 0 なので計算を省く(HPが負なら0にするのは下と同じ)
$execute if score #victim test.$(type)_damage.hi matches 0 if score #victim test.$(type)_damage.lo matches 0 run return run execute if score @s test.status.hp matches ..0 run scoreboard players set @s test.status.hp 0
$function test:damage/type_scale {type:"$(type)"}

# HPはまだ32bitなので、ダメージを32bitにして引く(収まらなければ 2147483647 で止まる)。
# ダメージが今のHP以上なら0にする(HPが既に負のときに大きな値を引くと、値が回って正に戻り生き返るため)
$scoreboard players operation #a test.big.hi = #victim test.$(type)_damage.hi
$scoreboard players operation #a test.big.lo = #victim test.$(type)_damage.lo
execute store result score #dmg_i test.temporary run function test:big/to_int
execute if score #dmg_i test.temporary >= @s test.status.hp run return run scoreboard players set @s test.status.hp 0
scoreboard players operation @s test.status.hp -= #dmg_i test.temporary
