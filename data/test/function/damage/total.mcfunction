#> test:damage/total
# #victim の6属性のダメージを足して #total_damage(test.big.hi / lo)に入れ、見せる文字(100で割った整数、3桁ごとのカンマ)を
# storage test: big.text に入れる
# @within
#   function test:battle/action/attack_hit
#   function test:battle/action/skill_cast/magic_hit
#   function test:battle/enemy_ai/part/magic_hit
#   function test:damage/display
scoreboard players operation #a test.big.hi = #victim test.fire_damage.hi
scoreboard players operation #a test.big.lo = #victim test.fire_damage.lo
scoreboard players operation #b test.big.hi = #victim test.water_damage.hi
scoreboard players operation #b test.big.lo = #victim test.water_damage.lo
function test:big/add
scoreboard players operation #b test.big.hi = #victim test.wood_damage.hi
scoreboard players operation #b test.big.lo = #victim test.wood_damage.lo
function test:big/add
scoreboard players operation #b test.big.hi = #victim test.metal_damage.hi
scoreboard players operation #b test.big.lo = #victim test.metal_damage.lo
function test:big/add
scoreboard players operation #b test.big.hi = #victim test.earth_damage.hi
scoreboard players operation #b test.big.lo = #victim test.earth_damage.lo
function test:big/add
scoreboard players operation #b test.big.hi = #victim test.physics_damage.hi
scoreboard players operation #b test.big.lo = #victim test.physics_damage.lo
function test:big/add
scoreboard players operation #total_damage test.big.hi = #a test.big.hi
scoreboard players operation #total_damage test.big.lo = #a test.big.lo
function test:big/text_int
