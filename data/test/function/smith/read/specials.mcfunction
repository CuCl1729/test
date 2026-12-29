#> test:smith/read/specials
# 特殊素材の記録を持たない古い武器は、付いている効果から読む(命中時のバフの id・右クリックの技の魔法構成。レベルは1)
# @within function test:smith/read
data modify storage test: smith.cd.test.specials set value []
data modify storage test: smith.hq set value []
data modify storage test: smith.hq set from storage test: smith.cd.test.buff_on_hit
data modify storage test: smith.q set from storage test: asset.action.materials
function test:smith/read/specials_loop
