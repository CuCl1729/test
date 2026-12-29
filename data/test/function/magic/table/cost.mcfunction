#> test:magic/table/cost
# 並べた要素(magic_table.build)を作るのに要る相を数え、足りるかを #asp_ok に入れる(asset.magic.aspect.<要素>。同じ要素も数だけ要る)
# @context プレイヤー
# @within
#   function test:magic/table/craft
#   function test:magic/table/open

function test:aspect/need/begin
data modify storage test: magic_table.cq set from storage test: magic_table.build
function test:magic/table/cost/loop
data modify storage test: aspect_work.cq set from storage test: asset.aspects
function test:aspect/need/check
