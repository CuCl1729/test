#> test:damage/pop_text
# ダメージのポップアップに、自分が持つ合計(test.damage_pop.hi / lo)を文字にして入れる(召喚の次のtick)
# @context ポップアップの text_display
# @within function test:tick
scoreboard players operation #a test.big.hi = @s test.damage_pop.hi
scoreboard players operation #a test.big.lo = @s test.damage_pop.lo
function test:big/text_int
function test:damage/pop_set with storage test: big
