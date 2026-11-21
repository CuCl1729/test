#> test:research/scan/match_item_one
# @context プレイヤー
# @input
#   macro {id, pred}
#       観測のidと、if items の条件(例: minecraft:wheat / *[minecraft:custom_data~{…}])
# @within function test:research/scan/match_item

$execute if items entity @s weapon.offhand $(pred) run data modify storage test: research_work.found set value "$(id)"
