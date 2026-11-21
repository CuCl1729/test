#> test:smith/fuse_enchants
# エンチャントを合わせる。全部を持ち、同じものはレベルを合計してそのエンチャントの上限で止める。合計(test.ench)は作り直す。
# どちらにも無ければ何も書かない(空の一覧があると、エンチャント台が「エンチャント済み」として断るため)
# @within function test:smith/fuse
data modify storage test: smith.nq set value []
execute if data storage test: smith.bd.test.enchants[0] run data modify storage test: smith.nq set from storage test: smith.bd.test.enchants
execute unless data storage test: smith.cd.test.enchants[0] unless data storage test: smith.nq[0] run return 0
execute unless data storage test: smith.cd.test.enchants run data modify storage test: smith.cd.test.enchants set value []
function test:smith/fuse_enchants_loop
data remove storage test: ench_work
data modify storage test: ench_work.list set from storage test: smith.cd.test.enchants
function test:enchant/compute
data modify storage test: smith.cd.test.ench set from storage test: ench_work.sum
data remove storage test: ench_work
data modify storage test: smith.a.components."minecraft:enchantment_glint_override" set value 1b
