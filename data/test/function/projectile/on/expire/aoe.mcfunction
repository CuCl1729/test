#> test:projectile/on/expire/aoe
# 何にも当たらなくてもその場で爆発して消える
# @context 射程が尽きた、範囲タイプと組み合わせた投射体
# @within function test:projectile/event_type

function test:projectile/burst

scoreboard players set #event_result test.temporary 2
