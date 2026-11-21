#> test:debug/update_display
# @within function test:debug/tick
scoreboard players operation "戦闘ID" test.debug.display = @s test.battle.id
scoreboard players operation "現在の手番" test.debug.display = @s test.battle.current_turn
scoreboard players operation "参加人数" test.debug.display = @s test.battle.member_count