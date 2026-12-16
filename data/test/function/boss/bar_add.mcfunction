#> test:boss/bar_add
# ボスバーを作り、storage test: boss_world.bars に記録する(test:boss/bar_gc が持ち主のいないものを消す)
# @context ボス
# @input
#   macro {n}
#       ボスバーの番号
# @within function test:boss/bar_set

$bossbar add test:boss_$(n) ""
$bossbar set test:boss_$(n) color purple
$bossbar set test:boss_$(n) max 100
$bossbar set test:boss_$(n) name {selector:"@s"}
$data modify storage test: boss_world.bars append value {n:$(n)}
