#> test:attack/prepare_damage
# storage test: attack.player(武器の custom_data)の damage から、通常攻撃のダメージを
# #damage に載せる。リアルタイムの test:attack/prepare と、ターン制の通常攻撃・剣のスキルで使う
# @context 攻撃者(プレイヤー)
# @within
#   function test:attack/prepare
#   function test:battle/action/attack_damage_player
#   function test:battle/action/weapon_skill/fire

function test:damage/pre_attack
function test:status/refresh {status:"crit_rate"}
function test:status/refresh {status:"crit_damage"}

scoreboard players operation #damage test.status.crit_rate = @s test.status.crit_rate

# 会心ダメージは15000=150%で持っている。damage/crit_applyには÷100した値(150)を渡す
# (プレイヤー自身のスコアは書き換えない。ステータス表示やターン制の計算がずれるため)
scoreboard players operation #damage test.status.crit_damage = @s test.status.crit_damage
scoreboard players operation #damage test.status.crit_damage /= #100 test.constant

scoreboard players operation #damage test.def.pene = @s test.def.pene

scoreboard players operation #damage test.fire_resist.pene = @s test.fire_resist.pene
scoreboard players operation #damage test.water_resist.pene = @s test.water_resist.pene
scoreboard players operation #damage test.wood_resist.pene = @s test.wood_resist.pene
scoreboard players operation #damage test.metal_resist.pene = @s test.metal_resist.pene
scoreboard players operation #damage test.earth_resist.pene = @s test.earth_resist.pene
scoreboard players operation #damage test.physics_resist.pene = @s test.physics_resist.pene

scoreboard players operation #damage test.fire_damage.hi = @s test.fire_damage.hi
scoreboard players operation #damage test.fire_damage.lo = @s test.fire_damage.lo
scoreboard players operation #damage test.water_damage.hi = @s test.water_damage.hi
scoreboard players operation #damage test.water_damage.lo = @s test.water_damage.lo
scoreboard players operation #damage test.wood_damage.hi = @s test.wood_damage.hi
scoreboard players operation #damage test.wood_damage.lo = @s test.wood_damage.lo
scoreboard players operation #damage test.metal_damage.hi = @s test.metal_damage.hi
scoreboard players operation #damage test.metal_damage.lo = @s test.metal_damage.lo
scoreboard players operation #damage test.earth_damage.hi = @s test.earth_damage.hi
scoreboard players operation #damage test.earth_damage.lo = @s test.earth_damage.lo
scoreboard players operation #damage test.physics_damage.hi = @s test.physics_damage.hi
scoreboard players operation #damage test.physics_damage.lo = @s test.physics_damage.lo
# 武器のエンチャントの威力+(武器の技も、ここで掛けた値を固定して使う)
execute if data storage test: attack.player.test.ench.dmg unless data storage test: attack.player.test.ench{dmg:0} run function test:enchant/weapon_damage
