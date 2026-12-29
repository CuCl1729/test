#> test:altar/pick_one
# @context 円の中のアイテム
# @within function test:altar/pick
execute store result score @s test.temporary run data get entity @s Item.count
execute if score @s test.temporary > #altar_want test.temporary run scoreboard players operation @s test.temporary = #altar_want test.temporary
scoreboard players operation #altar_want test.temporary -= @s test.temporary
scoreboard players operation #altar_got test.temporary += @s test.temporary
