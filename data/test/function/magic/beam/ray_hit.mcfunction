#> test:magic/beam/ray_hit
# ダメージとデバフを1回与え、同じパルスで二度当たらないよう目印を付ける
# @context 線が触れた敵
# @within function test:magic/beam/ray_step
tag @s add beam_hit
function test:magic/hit
