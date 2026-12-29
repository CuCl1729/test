#> test:smith/write/fx
# 集めた効果(smith.fx)を test.ench.fx に入れる。当たったときに読む test.ench は弾や範囲攻撃にも写されるので、そこに相乗りする。
# エンチャントの無い武器には、効果の無いまとめを先に作る(test.enchants は作らないので、あとでエンチャントできる)
# @within function test:smith/write

execute unless data storage test: smith.cd.test.ench run data modify storage test: ench_work.list set value []
execute unless data storage test: smith.cd.test.ench run function test:enchant/compute
execute unless data storage test: smith.cd.test.ench run data modify storage test: smith.cd.test.ench set from storage test: ench_work.sum
data remove storage test: ench_work
data modify storage test: smith.cd.test.ench.fx set from storage test: smith.fx
