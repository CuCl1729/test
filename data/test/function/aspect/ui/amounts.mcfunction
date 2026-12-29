#> test:aspect/ui/amounts
# 自分の相の量を1行の文字(テキストの一覧)にして aspect_work.amounts に置く
# @context プレイヤー(please 実行済み)
# @within
#   function test:aspect/ui/bulk
#   function test:debug/research_show
#   function test:research/ui/list

data modify storage test: aspect_work.amounts set value []
data modify storage test: aspect_work.vq set from storage test: asset.aspects
function test:aspect/ui/amounts/loop
