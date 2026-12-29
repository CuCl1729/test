#> test:altar/take
# 使う数(test.temporary)だけ取る。クリエイティブの人が投げた物は取らず、投げた人に返す
# @context 円の中のアイテム
# @within function test:altar/call
execute on origin run tag @s[type=player,gamemode=creative] add altar_free
execute if entity @a[tag=altar_free] run return run function test:altar/give_back
execute store result score #altar_left test.temporary run data get entity @s Item.count
scoreboard players operation #altar_left test.temporary -= @s test.temporary
execute if score #altar_left test.temporary matches 1.. run return run execute store result entity @s Item.count int 1 run scoreboard players get #altar_left test.temporary
scoreboard players reset @s
kill @s
