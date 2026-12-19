#> test:battle/action/flee_column
# その位置のブロックの中央で、高さを 0、+1、-1、+2、-2 ずらしながら立てる所を探し、見つかればそこへ移す
# @context 逃げたプレイヤー(調べる位置で)
# @within function test:battle/action/flee_ring

execute align xyz positioned ~0.5 ~ ~0.5 if function test:battle/action/flee_spot run return run tp @s ~ ~ ~
execute align xyz positioned ~0.5 ~1 ~0.5 if function test:battle/action/flee_spot run return run tp @s ~ ~ ~
execute align xyz positioned ~0.5 ~-1 ~0.5 if function test:battle/action/flee_spot run return run tp @s ~ ~ ~
execute align xyz positioned ~0.5 ~2 ~0.5 if function test:battle/action/flee_spot run return run tp @s ~ ~ ~
execute align xyz positioned ~0.5 ~-2 ~0.5 if function test:battle/action/flee_spot run return run tp @s ~ ~ ~
return fail
