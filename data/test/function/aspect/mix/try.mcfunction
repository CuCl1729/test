#> test:aspect/mix/try
# 2つの相が混ざるなら1つ作る。合わない組み合わせは何も減らない
# @context プレイヤー(please 実行済み)
# @input
#   macro {a, b}
#       混ぜる相
# @within function test:aspect/ui/pick

$execute unless data storage test: asset.aspect_mix."$(a)+$(b)" run return run data modify storage test: ui_work.notice set value {text:"混ざらない",color:"gray"}
$data modify storage test: aspect_work.m.id set from storage test: asset.aspect_mix."$(a)+$(b)"
function test:aspect/mix/make with storage test: aspect_work.m
