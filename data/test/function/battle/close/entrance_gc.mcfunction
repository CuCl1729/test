#> test:battle/close/entrance_gc
# どのアリーナの戦闘でもない入り口を消す。戦闘が終わったとき入り口のチャンクが読み込まれていないと、test:battle/close/end が消せずに残る
# @context 戦闘の入り口(battle_entrance)
# @within function test:tick
execute if score @s test.battle.id = #arena_1 test.arena.occupied run return 0
execute if score @s test.battle.id = #arena_2 test.arena.occupied run return 0
execute if score @s test.battle.id = #arena_3 test.arena.occupied run return 0
execute if score @s test.battle.id = #arena_4 test.arena.occupied run return 0
kill @s
