#> test:enchant/fx/kind/shield
# 武器の持ち主に、最大HPの percent % のシールドを張る
# @context 効果の相手
# @input
#   macro {percent, seconds}
# @within function test:enchant/fx/one

$execute as @a[scores={test.status.alive=1},tag=!downed] if score @s OhMyDatID = #fx_caster test.temporary run function test:enchant/fx/shield_add {percent:$(percent),seconds:$(seconds)}
