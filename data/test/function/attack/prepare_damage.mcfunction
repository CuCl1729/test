#> test:attack/prepare_damage
# storage test: attack.player(武器の custom_data)の damage から、通常攻撃のダメージを
# #damage に載せる。リアルタイムの test:attack/prepare と、ターン制の通常攻撃・剣のスキルで使う
# @context 攻撃者(プレイヤー)
# @within
#   function test:attack/prepare
#   function test:battle/action/attack/damage_player
#   function test:battle/action/weapon_skill/fire

function test:damage/pre_attack
function test:status/refresh {status:"crit_rate"}
function test:status/refresh {status:"crit_damage"}

function test:damage/set/copy {from:"@s",to:"#damage"}
function test:damage/set/crit

# 会心ダメージは15000=150%で持っている。damage/crit/applyには÷100した値(150)を渡す
# (プレイヤー自身のスコアは書き換えない。ステータス表示やターン制の計算がずれるため)

# 武器のエンチャントの威力+(武器の技も、ここで掛けた値を固定して使う)
execute if data storage test: attack.player.test.ench.dmg unless data storage test: attack.player.test.ench{dmg:0} run function test:enchant/weapon/damage
# 特殊合成の「自分の状態で増えるダメージ」
execute if data storage test: attack.player.test.ench.fx.self[0] run function test:enchant/fx/run {path:"attack.player.test.ench.fx.self"}
