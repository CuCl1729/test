#> test:smith/fuse_specials
# 特殊素材の効果を合わせる。両方を持ち、同じものはレベルを合計する(シートの上限で止まる)。
# 右クリックの技は両方を持ち、同じ特殊素材の技は1本目のものを残して倍率だけ高い方にする
# @within function test:smith/fuse
data modify storage test: smith.pq set value []
execute if data storage test: smith.bd.test.specials[0] run data modify storage test: smith.pq set from storage test: smith.bd.test.specials
function test:smith/fuse_specials_loop
data modify storage test: smith.aq set value []
execute if data storage test: smith.bd.test.weapon_actions[0] run data modify storage test: smith.aq set from storage test: smith.bd.test.weapon_actions
function test:smith/fuse_actions_loop
