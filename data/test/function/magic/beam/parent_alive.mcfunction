#> test:magic/beam/parent_alive
# 今 tick の終わりに消される予定でなければ「まだ居る」
# @context ビームが乗っている元
# @within function test:magic/beam/parent_check
execute unless entity @s[tag=kill] run scoreboard players set #beam_vehicle test.temporary 1
