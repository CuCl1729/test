#> test:smith/write/fx_loop
# smith.q(特殊素材と特殊合成の記録)から、武器の効果 smith.fx.<きっかけ> を1件ずつ集める
# @within
#   function test:smith/write
#   function test:smith/write/fx_loop

execute unless data storage test: smith.q[0] run return 0
function test:smith/write/fx_one with storage test: smith.q[0]
data remove storage test: smith.q[0]
function test:smith/write/fx_loop
