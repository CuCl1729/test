#> test:enchant/craft/roll_pool
# 抽選の表と重みの合計を ench_work に写す
# @input
#   macro {target}
#       weapon / magic
# @within function test:enchant/craft/roll
$data modify storage test: ench_work.pmax set from storage test: asset.enchant_total.$(target)
$data modify storage test: ench_work.pool_all set from storage test: asset.enchant_pool.$(target)
