#> test:battle/enemy_ai/gimmick/heal
# 自分のHPを回復する
# @context 手番の敵
# @input
#   macro {percent}
#       回復量(最大HPの何%)
# @within
#   function test:battle/enemy_ai/gimmick/molt
#   function test:battle/enemy_ai/roll/act_gimmick

execute store result score #heal_before test.big.hi run scoreboard players get @s test.status.hp.hi
execute store result score #heal_before test.big.lo run scoreboard players get @s test.status.hp.lo
$function test:consumable/heal {stat:"hp",percent:$(percent),flat:0}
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

tellraw @a[distance=..64] ["",{selector:"@s"},{text:" は",color:gray},{storage:"test:",nbt:"big.text",interpret:true,color:green},{text:"回復した！",color:gray}]

function test:battle/turn_end
