#> test:consumable/heal
# 回復量 = 最大値 × percent ÷ 100 + flat × 100(HP・MPのスコアは装備の説明文の値の×100で持っているため)。
# 最大値を超えた分は切る(status/regene/hpと同じ)。回復の種類を増やすときは、ここに引数を足して1か所で計算する
# @context 回復する人
# @input
#   macro {stat, percent, flat}
#       "hp" か "mp" / percent: 最大値の何%か / flat: 固定の量(装備の説明文と同じ単位)
# @within
#   function test:battle/enemy_ai/gimmick/heal
#   function test:consumable/effect/heal_hp
#   function test:consumable/effect/heal_mp
#   function test:enchant/fx/kind/heal
#   function test:enchant/hit/kill_heal
#   function test:job/skill/handler/restore
#   function test:status/revive

# HP・MPとその最大値は大きな数。flat×100 を先に作って #b に置き、最大値×percent÷100 を足す
$scoreboard players set #big_x test.temporary $(flat)
function test:big/from_int
scoreboard players set #big_p test.temporary 10000
function test:big/mul_pct
scoreboard players operation #b test.big.hi = #a test.big.hi
scoreboard players operation #b test.big.lo = #a test.big.lo
$execute store result score #a test.big.hi run scoreboard players get @s test.status.$(stat)_max.hi
$execute store result score #a test.big.lo run scoreboard players get @s test.status.$(stat)_max.lo
$scoreboard players set #big_p test.temporary $(percent)
function test:big/mul_pct
function test:big/add
scoreboard players operation #b test.big.hi = #a test.big.hi
scoreboard players operation #b test.big.lo = #a test.big.lo
$function test:status/$(stat)/heal
