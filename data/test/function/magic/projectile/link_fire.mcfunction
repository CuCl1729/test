#> test:magic/projectile/link_fire
# きっかけが来たので、今の位置と飛んでいる向きで次の段を始め、弾は消える。
# 弾自身の効果(範囲と組んでいても)は出さない。当たっていないため
# @context 次の段が「時間で・接触で・再使用で」の弾
# @within
#   function test:magic/place/recast
#   function test:projectile/move_body
execute at @s run function test:magic/chain/next
function test:projectile/kill
