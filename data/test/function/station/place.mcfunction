#> test:station/place
# 樽を置き、飾りを付け、今のモードに入る
# @context 設置された(または樽が無くなった)ステーションのマーカー
# @within
#   function test:debug/spawn_station
#   function test:station/no_barrel
#   function test:trigger/place

setblock ~ ~ ~ barrel
function test:station/decorate_by_id with entity @s data.station
function test:station/enter_mode

tag @s remove summoned
