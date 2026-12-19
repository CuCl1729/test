#> test:shield/absorb
# HPが減る前に、シールドが先に受ける。#b(減る量)をシールドで受けた残りにし、シールドを減らす。#a は変えない
# @context HPが減る人
# @input
#   score #b test.big.hi / lo  減る量(大きな数)
# @within
#   function test:buff/resource/apply
#   function test:status/hp/lose
execute unless score @s test.status.shield.hi matches 1.. unless score @s test.status.shield.lo matches 1.. run return 0
execute if score @s test.status.shield.hi matches ..-1 run return 0
scoreboard players operation #sh_sa test.big.hi = #a test.big.hi
scoreboard players operation #sh_sa test.big.lo = #a test.big.lo
scoreboard players operation #a test.big.hi = @s test.status.shield.hi
scoreboard players operation #a test.big.lo = @s test.status.shield.lo
execute store result score #sh_c test.temporary run function test:big/cmp
# シールド ≥ 減る量: シールドだけ減り、HPは減らない
execute unless score #sh_c test.temporary matches -1 run function test:big/sub
execute unless score #sh_c test.temporary matches -1 run scoreboard players operation @s test.status.shield.hi = #a test.big.hi
execute unless score #sh_c test.temporary matches -1 run scoreboard players operation @s test.status.shield.lo = #a test.big.lo
execute unless score #sh_c test.temporary matches -1 run scoreboard players set #b test.big.hi 0
execute unless score #sh_c test.temporary matches -1 run scoreboard players set #b test.big.lo 0
# シールド < 減る量: シールドは0になり、残りがHPへ
execute if score #sh_c test.temporary matches -1 run function test:shield/absorb_rest
execute if score @s test.status.shield.hi matches 0 if score @s test.status.shield.lo matches 0 run function test:shield/clear
scoreboard players operation #a test.big.hi = #sh_sa test.big.hi
scoreboard players operation #a test.big.lo = #sh_sa test.big.lo
