#> test:enchant/fx/kind/heal
# 武器の持ち主の HP か MP を回復する(最大値の percent % + flat)
# @context 効果の相手
# @input
#   macro {stat, percent, flat}
# @within function test:enchant/fx/one

$execute as @a[scores={test.status.alive=1},tag=!downed] if score @s OhMyDatID = #fx_caster test.temporary run function test:consumable/heal {stat:"$(stat)",percent:$(percent),flat:$(flat)}
