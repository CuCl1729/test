#> test:status/hp/lose
# HPから #b(大きな数のダメージ)を引き、test:status/hp/sync を呼ぶ(0を下回ったら0、範囲を出たら止める)。最大HPでは切らない
# @context ダメージを受ける相手
# シールドが先に受ける(血の契約でHPを払うときは受けない)
# @within
#   function test:consumable/heal
#   function test:damage/apply_type
#   function test:enchant/hit/extra_deal
#   function test:status/mp/spend_blood
execute unless score #hp_pay test.temporary matches 1 run function test:shield/absorb
execute store result score #a test.big.hi run scoreboard players get @s test.status.hp.hi
execute store result score #a test.big.lo run scoreboard players get @s test.status.hp.lo
function test:big/sub
scoreboard players operation @s test.status.hp.hi = #a test.big.hi
scoreboard players operation @s test.status.hp.lo = #a test.big.lo
function test:status/hp/sync
