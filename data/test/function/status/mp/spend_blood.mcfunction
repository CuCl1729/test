#> test:status/mp/spend_blood
# 血の契約(test.job.blood_rate ≥ 1)のときの支払い。MPの代わりに、消費量 × blood_rate% をHPで払う。
# 払った後のHPが1(内部100)を下回るなら何も変えずに0、払えたら1を返す
# @context 払う人
# @within
#   function test:consumable/heal
#   function test:status/mp/spend
function test:big/from_int
scoreboard players operation #big_p test.temporary = @s test.job.blood_rate
function test:big/mul_pct
scoreboard players operation #blood_cost test.big.hi = #a test.big.hi
scoreboard players operation #blood_cost test.big.lo = #a test.big.lo
scoreboard players set #b test.big.hi 0
scoreboard players set #b test.big.lo 100
function test:big/add
scoreboard players operation #b test.big.hi = #a test.big.hi
scoreboard players operation #b test.big.lo = #a test.big.lo
execute store result score #a test.big.hi run scoreboard players get @s test.status.hp.hi
execute store result score #a test.big.lo run scoreboard players get @s test.status.hp.lo
execute store result score #res_cmp test.temporary run function test:big/cmp
execute if score #res_cmp test.temporary matches -1 run return 0
scoreboard players operation #b test.big.hi = #blood_cost test.big.hi
scoreboard players operation #b test.big.lo = #blood_cost test.big.lo
scoreboard players set #hp_pay test.temporary 1
function test:status/hp/lose
scoreboard players set #hp_pay test.temporary 0
return 1
