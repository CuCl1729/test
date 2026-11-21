#> test:battle/ui/skill_effect_poll
# 現在手番のプレイヤーが効果選択(トグル/決定)を行ったか確認する(チャット式)
# @context 戦闘マーカー
# @within function test:battle/tick

scoreboard players operation #battle_turn test.battle.id = @s test.battle.id
scoreboard players operation #battle_turn test.battle.current_turn = @s test.battle.current_turn

execute at @s as @a[tag=battle_member,distance=..64,scores={test.battle.skill_effect=1..}] if score @s test.battle.id = #battle_turn test.battle.id if score @s test.battle.turn_order = #battle_turn test.battle.current_turn run function test:battle/ui/skill_effect_resolve
