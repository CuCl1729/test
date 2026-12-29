#> test:enchant/fx/kind/buff
# 武器の持ち主にバフを付ける
# @context 効果の相手
# @input
#   macro {buff, stacks}
# @within function test:enchant/fx/one

$execute as @a[scores={test.status.alive=1},tag=!downed] if score @s OhMyDatID = #fx_caster test.temporary run function test:buff/apply {id:"$(buff)",stacks:$(stacks)}
