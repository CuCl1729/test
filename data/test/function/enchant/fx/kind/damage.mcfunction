#> test:enchant/fx/kind/damage
# 相手に、武器の持ち主の攻撃力の percent % の追加ダメージを与える。会心は掛けない。防御と耐性は掛ける
# @context 効果の相手
# @input
#   macro {element, percent}
# @within function test:enchant/fx/one

execute unless score @s test.status.alive matches 1 run return 0
scoreboard players set #a test.big.hi 0
scoreboard players set #a test.big.lo 0
execute as @a if score @s OhMyDatID = #fx_caster test.temporary run scoreboard players operation #a test.big.hi = @s test.status.atk.hi
execute as @a if score @s OhMyDatID = #fx_caster test.temporary run scoreboard players operation #a test.big.lo = @s test.status.atk.lo
$scoreboard players set #big_p test.temporary $(percent)
function test:big/mul_pct
$function test:enchant/hit/extra_deal {type:"$(element)"}
