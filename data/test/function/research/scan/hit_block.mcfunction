#> test:research/scan/hit_block
# 実行位置 = 視線が当たったブロック。asset.scan_block と照合する
# @context プレイヤー
# @within function test:research/scan/ray

scoreboard players set #scan_hit test.temporary 1
data modify storage test: research_work.q set from storage test: asset.scan_block
function test:research/scan/match_block
