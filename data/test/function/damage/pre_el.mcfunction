#> test:damage/pre_el
# storage test: <src>.<el> の倍率から、その属性のダメージ(大きな数)を作り、#damage と @s の test.<el>_damage に入れる。
# 攻撃力×atk% + 最大HP×hp_max% + 防御×def% + base(項ごとに切り捨て)
# @context 攻撃者
# @input
#   macro {src, el}
#       src: 倍率の場所(attack.player.damage / magic.player.data.magic)、el: 属性
# @within
#   function test:damage/pre_attack
#   function test:damage/pre_magic
$execute store result score #big_x test.temporary run data get storage test: $(src).$(el).base
function test:big/from_int
scoreboard players operation #dmg_acc test.big.hi = #a test.big.hi
scoreboard players operation #dmg_acc test.big.lo = #a test.big.lo
$execute store result score #big_p test.temporary run data get storage test: $(src).$(el).atk
function test:damage/stat_term {stat:"atk"}
$execute store result score #big_p test.temporary run data get storage test: $(src).$(el).hp_max
function test:damage/stat_term {stat:"hp_max"}
$execute store result score #big_p test.temporary run data get storage test: $(src).$(el).def
function test:damage/stat_term {stat:"def"}
$scoreboard players operation #damage test.$(el)_damage.hi = #dmg_acc test.big.hi
$scoreboard players operation #damage test.$(el)_damage.lo = #dmg_acc test.big.lo
$scoreboard players operation @s test.$(el)_damage.hi = #dmg_acc test.big.hi
$scoreboard players operation @s test.$(el)_damage.lo = #dmg_acc test.big.lo
