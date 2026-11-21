#> test:enchant/roll_pool
# @macro target: weapon / magic。抽選の表と重みの合計を ench_work に写す
$data modify storage test: ench_work.pmax set from storage test: asset.enchant_total.$(target)
$data modify storage test: ench_work.pool_all set from storage test: asset.enchant_pool.$(target)
