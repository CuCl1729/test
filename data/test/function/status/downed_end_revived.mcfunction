#> test:status/downed_end_revived
# 倒れた状態を終える(蘇生の魔法・アイテム、味方に起こされた、セーフエリアへ戻った)
# @context 倒れていた人
# @within
#   function test:consumable/heal
#   function test:status/downed_end_return
#   function test:status/downed_tick
#   function test:status/revive
tag @s remove downed
tag @s remove downed_wipe
scoreboard players set @s test.status.downed_timer 0
scoreboard players set @s test.give_up 0
effect clear @s minecraft:blindness
effect clear @s minecraft:slowness
effect clear @s minecraft:weakness
