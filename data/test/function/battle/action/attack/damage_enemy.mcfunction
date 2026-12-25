#> test:battle/action/attack/damage_enemy
# 攻撃力をそのまま、その敵の攻撃属性(data.attack_element。シートの「攻撃属性」、無ければ物理)の
# ダメージとして #damage に載せる
# @context 攻撃する敵
# @within
#   function test:action_ai/strike
#   function test:battle/action/attack/resolve

function test:damage/set/zero

data modify storage test: enemy_attack set value {element:"physics"}
data modify storage test: enemy_attack.element set from entity @s data.attack_element
function test:battle/action/attack/damage_enemy_element with storage test: enemy_attack

function test:damage/set/crit
scoreboard players operation #damage test.def.pene = @s test.def.pene

