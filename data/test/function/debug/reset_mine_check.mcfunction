#> test:debug/reset_mine_check
# 範囲の中にいれば元に戻す
# @context プレイヤー
# @input
#   macro {id, dim}
#       鉱山のidと今いるマップ
# @within function test:debug/reset_mine_loop

$data modify storage test: mine_work.here_area set from storage test: asset.mine.$(id).area
$data modify storage test: mine_work.here_area.id set value "$(id)"
$data modify storage test: mine_work.here_area.dim set value "$(dim)"
function test:debug/reset_mine_area with storage test: mine_work.here_area
