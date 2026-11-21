#> test:machine/port/sort_here
# @context 機械のマーカー(実行位置は搬入口)
# @within function test:machine/port/sort

data modify storage test: machine_work.items set value []
data modify storage test: machine_work.items set from block ~ ~ ~ Items
function test:machine/port/sort_item_loop
