#> test:battle/edge/reach
# 端に着いた。自分の手番なら逃げる(ボス戦は断られる)。逃げられなかったときと手番以外は立ち位置へ戻す
# @context アリーナにいる戦闘中のプレイヤー
# @within function test:battle/edge/check

execute if function test:battle/ui/current_actor run function test:battle/action/flee
execute unless score @s test.battle.id matches 1.. run return 0

execute unless function test:battle/ui/current_actor run tellraw @s [{text:"今は逃げられない",color:gray}]
function test:battle/slot/tp
