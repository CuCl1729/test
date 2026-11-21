#> test:projectile/on/hit_entity/aoe
# 着弾地点で爆発して消える
# @context 対象に触れた、範囲タイプと組み合わせた投射体
# @within function test:projectile/event_type

function test:projectile/burst

scoreboard players set #event_result test.temporary 2
