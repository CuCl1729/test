#> test:magic/field/vehicle_alive
# 今 tick の終わりに消される予定でなければ「まだ居る」
# @context 場が乗っている元
# @within function test:magic/field/detach_check
execute unless entity @s[tag=kill] run scoreboard players set #field_vehicle test.temporary 1
