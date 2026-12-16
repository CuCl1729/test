#> test:boss/bar_set
# ボスバーの値(HPの%)と、見せる相手を入れ直す。
# 見せる相手: ターン制の戦闘中は同じ戦闘の人、test:action では32ブロック以内の人。ほか(test:turn のフィールド)は誰にも見せない
# @context ボス(at @s)
# @input
#   macro {n}
#       ボスバーの番号(test.boss.bar)
# @within function test:boss/bar

$execute unless data storage test: boss_world.bars[{n:$(n)}] run function test:boss/bar_add {n:$(n)}

scoreboard players set #hp_ratio test.temporary 100
scoreboard players set #hp_digits test.temporary 2
function test:status/hp_ratio
$execute store result bossbar test:boss_$(n) value run scoreboard players get #hp_ratio test.temporary

tag @a remove boss_view
execute if score @s test.battle.id matches 1.. run scoreboard players operation #boss_battle test.battle.id = @s test.battle.id
execute if score @s test.battle.id matches 1.. as @a[tag=battle_member] if score @s test.battle.id = #boss_battle test.battle.id run tag @s add boss_view
execute unless score @s test.battle.id matches 1.. if dimension test:action run tag @a[distance=..32] add boss_view
$bossbar set test:boss_$(n) players @a[tag=boss_view]
tag @a remove boss_view
