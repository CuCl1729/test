#> test:enchant/fx/kind/while_shield
# 自分にシールドがある間、武器のダメージを percent % にする(test:attack/prepare_damage が呼ぶ)
# @context 攻撃する人
# @input
#   macro {percent}
# @within function test:enchant/fx/one

execute unless score @s test.status.shield.hi matches 1.. unless score @s test.status.shield.lo matches 1.. run return 0
$scoreboard players set #big_p test.temporary $(percent)
function test:damage/set/scale {who:"#damage"}
