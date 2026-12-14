#> test:equip/proc/watch_below
# percent: しきい値(最大値の何%)。stat×100 が max×percent を「下回った瞬間」に1回だけ id のイベントを予約する。
# 下回っている間はタグ equip_below.<id> を持ち、しきい値以上に戻ったら外す(また発動できるようになる)。
# @context プレイヤー(at @s)
# @input
#   macro {id, stat, max}
#       イベント / stat・max: 見張るスコア test.status.<stat> と最大値 test.status.<max> /
#   macro {percent}
# @within function test:equip/proc/watch_check_entry

# stat と max は大きな数。stat×100 < max×percent を、L = floor(max×percent÷100) と余り r で正確に比べる:
# 下回る ⇔ stat < L、または r ≠ 0 で stat = L(max を100で割った余りは lo を100で割った余りと同じ)
$execute store result score #a test.big.hi run scoreboard players get @s test.status.$(max).hi
$execute store result score #a test.big.lo run scoreboard players get @s test.status.$(max).lo
$scoreboard players set #big_p test.temporary $(percent)
scoreboard players operation #watch_r test.temporary = #a test.big.lo
scoreboard players operation #watch_r test.temporary %= #100 test.constant
scoreboard players operation #watch_r test.temporary *= #big_p test.temporary
scoreboard players operation #watch_r test.temporary %= #100 test.constant
function test:big/mul_pct
scoreboard players operation #b test.big.hi = #a test.big.hi
scoreboard players operation #b test.big.lo = #a test.big.lo
$execute store result score #a test.big.hi run scoreboard players get @s test.status.$(stat).hi
$execute store result score #a test.big.lo run scoreboard players get @s test.status.$(stat).lo
execute store result score #watch_cmp test.temporary run function test:big/cmp
execute if score #watch_cmp test.temporary matches 0 unless score #watch_r test.temporary matches 0 run scoreboard players set #watch_cmp test.temporary -1

$execute if score #watch_cmp test.temporary matches 0.. run return run tag @s remove equip_below.$(id)
$execute if entity @s[tag=equip_below.$(id)] run return 0

$tag @s add equip_below.$(id)
execute unless score @s test.status.alive matches 1 run return 0
$function test:debug/log {msg:"防具の自動発動: しきい値を下回った($(id))"}
$function test:equip/proc/queue {event:"$(id)"}
