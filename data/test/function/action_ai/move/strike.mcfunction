#> test:action_ai/move/strike
# 技を当てる。対象を選び(target_<shape>)、攻撃力 × power% の攻撃属性のダメージ(会心なし)と、技の命中時バフ
# @context 敵(実行位置は敵)
# @input
#   macro {shape, range, half, power}
# @within function test:action_ai/move/windup

tag @a remove action_ai_target
$function test:action_ai/move/target_$(shape) {range:$(range),half:$(half)}
playsound minecraft:entity.player.attack.sweep hostile @a[distance=..24] ~ ~ ~ 0.8 0.8
execute unless entity @a[tag=action_ai_target] run return 0

data modify storage test: action_ai_work.dmg set value {element:"physics"}
data modify storage test: action_ai_work.dmg.element set from entity @s data.attack_element
$data modify storage test: action_ai_work.dmg.power set value $(power)
function test:battle/enemy_ai/part/strike_damage with storage test: action_ai_work.dmg

data modify storage test: enemy_ai_work.hit_buff set from entity @s data.ai_action.cur.buffs
function test:buff/from/live
execute as @a[tag=action_ai_target] at @s run function test:action_ai/move/hit
function test:buff/from/end
tag @a remove action_ai_target
