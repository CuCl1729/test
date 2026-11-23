#> test:magic/chain/press
# 右クリックの検知(using_item)は押している間ずっと毎 tick 来るので、つないだ魔法は押し始めだけを受け付ける
# (押しっぱなしで「置く」と「再使用で起動」が続けて起きないように)。前の検知から2 tick 以内なら押し続けとして 0 を返す
# @context 詠唱者
# @within function test:action/cast
execute store result score #press_now test.temporary run time query gametime
# 同じ tick の2回目からは1回目の答えを返す(1回の右クリックで武器の技を順に出すとき、2つ目以降を押し続けと見ない)
execute if score @s test.magic.press = #press_now test.temporary run return run scoreboard players get @s test.magic.press_fresh
scoreboard players operation #press_gap test.temporary = #press_now test.temporary
scoreboard players operation #press_gap test.temporary -= @s test.magic.press
scoreboard players operation @s test.magic.press = #press_now test.temporary
scoreboard players set @s test.magic.press_fresh 0
execute if score #press_gap test.temporary matches ..2 run return 0
scoreboard players set @s test.magic.press_fresh 1
return 1
