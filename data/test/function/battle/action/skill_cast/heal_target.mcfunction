#> test:battle/action/skill_cast/heal_target
# magic/effect/healは@sのHPを増やす再帰関数なので、呼ぶ前後の差から
# 実際の回復量を求めて表示する(HPは内部で100倍値の大きな数なので、表示は test:big/text)
# @context 回復する対象
# @within
#   function test:battle/action/skill_cast/apply_aoe
#   function test:battle/action/skill_cast/apply_self

execute store result score #heal_before test.big.hi run scoreboard players get @s test.status.hp.hi
execute store result score #heal_before test.big.lo run scoreboard players get @s test.status.hp.lo

scoreboard players reset @s test.repeat
function test:magic/effect/heal

# 回復した量 = 後のHP − 前のHP(大きな数)。見せるのは test:big/text の文字。#heal_amount は回復したら1
execute store result score #a test.big.hi run scoreboard players get @s test.status.hp.hi
execute store result score #a test.big.lo run scoreboard players get @s test.status.hp.lo
scoreboard players operation #b test.big.hi = #heal_before test.big.hi
scoreboard players operation #b test.big.lo = #heal_before test.big.lo
function test:big/sub
scoreboard players set #heal_amount test.temporary 0
execute if score #a test.big.hi matches 1.. run scoreboard players set #heal_amount test.temporary 1
execute if score #a test.big.hi matches 0 if score #a test.big.lo matches 1.. run scoreboard players set #heal_amount test.temporary 1
function test:big/text

execute if score #heal_amount test.temporary matches 1.. run tellraw @a[distance=..64] ["",{selector:"@s"},{text:" は",color:gray},{storage:"test:",nbt:"big.text",interpret:true,color:green},{text:"回復した！",color:gray}]
