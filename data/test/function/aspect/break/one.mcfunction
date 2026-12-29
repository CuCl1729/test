#> test:aspect/break/one
# @context 分解台のマーカー(at 樽)
# @input
#   macro {slot, i, key}
#       スロット、その何番目か、アイテムのキー
# @within function test:aspect/break/slot

$execute unless data storage test: asset.aspect_item."$(key)" run return 0
$data modify storage test: aspect_work.q set from storage test: asset.aspect_item."$(key)"
$scoreboard players operation #asp_count test.temporary = #cn$(i) test.temporary
function test:aspect/break/sum_loop
scoreboard players set #asp_any test.temporary 1
$execute unless entity @a[tag=station_user,gamemode=creative] run data remove block ~ ~ ~ Items[{Slot:$(slot)b}]
