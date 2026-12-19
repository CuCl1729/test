#> test:status/scale/term
# 内部。1件の変換ルール {from, rate} を評価し、floor(P_base(from) × rate / 100) を #scale_acc test.big.hi / lo に足す。
# 装備キャッシュの更新順に依存しないよう、先に test:status/gear で from を更新してから P_base を読む。
# 成功したら 1、装備取得失敗または範囲外なら 0 を返す
# @context プレイヤー
# @input
#   macro {from, rate}
#       参照元ステータス名 / 割合(整数%)
# @within
#   function test:consumable/heal
#   function test:status/scale/loop
$execute store result score #scale_ok test.buff.work run function test:status/gear {status:"$(from)"}
execute if score #scale_ok test.buff.work matches 0 run return 0

$execute store result score #scale_ok test.buff.work run function test:status/passive_base {status:"$(from)"}
execute if score #scale_ok test.buff.work matches 0 run return 0

$execute if data storage test: asset.big_stat.$(from) run scoreboard players operation #a test.big.hi = #passive_p test.big.hi
$execute if data storage test: asset.big_stat.$(from) run scoreboard players operation #a test.big.lo = #passive_p test.big.lo
$execute unless data storage test: asset.big_stat.$(from) run scoreboard players operation #big_x test.temporary = #passive_p test.buff.work
$execute unless data storage test: asset.big_stat.$(from) run function test:big/from_int

$scoreboard players set #big_p test.temporary $(rate)
function test:big/mul_pct
execute if score #big_ok test.temporary matches 0 run return 0
execute if score #big_c test.temporary matches ..-2147483648 run return 0

scoreboard players operation #b test.big.hi = #scale_acc test.big.hi
scoreboard players operation #b test.big.lo = #scale_acc test.big.lo
function test:big/add
execute if score #big_ok test.temporary matches 0 run return 0
execute if score #big_s test.temporary matches ..-2147483648 run return 0

scoreboard players operation #scale_acc test.big.hi = #a test.big.hi
scoreboard players operation #scale_acc test.big.lo = #a test.big.lo
return 1
