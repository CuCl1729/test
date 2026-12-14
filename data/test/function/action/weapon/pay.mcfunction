#> test:action/weapon/pay
# magic.player.cost(コンパイル済み装備から来た、反動や杖割引を含まない信頼済みの
# 非負整数。単位は従来の武器MP消費と同じ)を払う。MPが足りなければ何も払わずに fail、払えたら1を返す
# @context 武器の発動者
# @within function test:action/cast

scoreboard players set #weapon_mp_cost test.temporary 0
execute store result score #weapon_mp_cost test.temporary run data get storage test: magic.player.cost

scoreboard players operation #big_x test.temporary = #weapon_mp_cost test.temporary
execute if function test:status/mp/spend run return 1
tellraw @s [{text:"MPが足りません",color:gray}]
return 0
