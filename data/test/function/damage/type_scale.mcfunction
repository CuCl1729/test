#> test:damage/type_scale
# #victim test.<type>_damage(攻撃側の補正を掛けた生のダメージ。大きな数)に、耐性・被ダメージ増加率・防御の通過倍率
# (先に test:damage/def_rate)を掛ける。HPは引かない。test:damage/apply_type とバフの属性付きダメージが共有する
# @context ダメージを受ける側
# @input
#   macro {type}
#       fire | water | wood | metal | earth | physics
# @within
#   function test:buff/resource/mitigate/unit
#   function test:damage/apply_type
#   function test:enchant/hit/extra_deal

$scoreboard players operation #victim test.$(type)_resist = @s test.$(type)_resist
$scoreboard players operation #victim test.$(type)_damage_inc.bonus = @s test.$(type)_damage_inc.bonus

# 耐性の倍率(%) = 100 − 耐性 + 攻撃側の耐性貫通 + 防御側の耐性デバフ。耐性が100以上で貫通が無ければ0(その属性は効かない)。
# 負のまま掛けるとダメージが負になるので0で止める
$scoreboard players operation #victim test.$(type)_resist -= #100 test.constant
$scoreboard players operation #victim test.$(type)_resist *= #-1 test.constant
$scoreboard players operation #victim test.$(type)_resist += #damage test.$(type)_resist.pene
$scoreboard players operation #victim test.$(type)_resist += @s test.$(type)_resist.debuff
$execute if score #victim test.$(type)_resist matches ..-1 run scoreboard players set #victim test.$(type)_resist 0
$scoreboard players operation #a test.big.hi = #victim test.$(type)_damage.hi
$scoreboard players operation #a test.big.lo = #victim test.$(type)_damage.lo
# 掛けるたびに切り捨てる(test:big/mul_pct)。100% は掛けても同じなので省く
$scoreboard players operation #big_p test.temporary = #victim test.$(type)_resist
execute unless score #big_p test.temporary matches 100 run function test:big/mul_pct

# 被ダメージ増加率(%)も、負なら0として扱う
$execute if score #victim test.$(type)_damage_inc.bonus matches ..-1 run scoreboard players set #victim test.$(type)_damage_inc.bonus 0
$scoreboard players operation #big_p test.temporary = #victim test.$(type)_damage_inc.bonus
execute unless score #big_p test.temporary matches 100 run function test:big/mul_pct

scoreboard players operation #big_p test.temporary = #def_pass test.temporary
execute unless score #big_p test.temporary matches 100 run function test:big/mul_pct

# 範囲を超えた掛け算は test:big/mul_pct が上限で止める。負になるのは元のダメージが負のときだけなので、0 にする
execute if score #a test.big.hi matches ..-1 run scoreboard players set #a test.big.lo 0
execute if score #a test.big.hi matches ..-1 run scoreboard players set #a test.big.hi 0
$scoreboard players operation #victim test.$(type)_damage.hi = #a test.big.hi
$scoreboard players operation #victim test.$(type)_damage.lo = #a test.big.lo
