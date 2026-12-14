#> test:action_ai/strike
# 予兆が終わった瞬間に当てる。範囲 0 は射程の内の一番近い1人、1以上は半径の内の全員。
# ダメージはターン制で敵が通常攻撃するときと同じ(test:battle/action/attack_damage_enemy → damage/ → 命中時のバフ)
# @context 敵(実行位置は敵)
# @input
#   macro {radius, range}
# @within function test:action_ai/windup
tag @a remove action_ai_target
$scoreboard players set #ai_r test.temporary $(radius)
$execute if score #ai_r test.temporary matches 0 as @a[distance=..$(range),gamemode=!spectator,tag=!downed,scores={test.status.alive=1},sort=nearest,limit=1] run tag @s add action_ai_target
$execute if score #ai_r test.temporary matches 1.. as @a[distance=..$(radius),gamemode=!spectator,tag=!downed,scores={test.status.alive=1}] run tag @s add action_ai_target
playsound minecraft:entity.player.attack.sweep hostile @a[distance=..24] ~ ~ ~ 0.8 0.8
execute unless entity @a[tag=action_ai_target] run return 0
function test:battle/action/attack_damage_enemy
tag @s add battle_attacker
execute as @a[tag=action_ai_target] at @s run function test:action_ai/hit
tag @s remove battle_attacker
tag @a remove action_ai_target
