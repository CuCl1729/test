#> test:station/migrate_one
# @context 古いステーションのマーカー
# @input
#   macro {old, id, mode}
#       古いタグ / id・mode: 新しいステーションの種類とモード番号
# @within function test:station/migrate

$data modify entity @s data.station set value {id:"$(id)",mode:$(mode)}
tag @s add station
$tag @s remove $(old)
tag @s remove station_decorated
