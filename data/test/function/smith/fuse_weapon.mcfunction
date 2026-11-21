#> test:smith/fuse_weapon
# 武器の性能(weapon[] の {type, value}。射程など)を合わせる。同じ種類は高い方(MPのような費用は低い方)、無い種類は足す。
# 右クリックの技の aoe_* は技の一覧から作り直すので、ここでは扱わない(test:smith/write_mirror)
# @within function test:smith/fuse
data modify storage test: smith.wq set value []
execute if data storage test: smith.bd.weapon[0] run data modify storage test: smith.wq set from storage test: smith.bd.weapon
execute unless data storage test: smith.cd.weapon run data modify storage test: smith.cd.weapon set value []
function test:smith/fuse_weapon_loop
