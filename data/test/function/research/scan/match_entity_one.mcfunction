#> test:research/scan/match_entity_one
# @context エンティティ
# @input
#   macro {id, sel}
#       観測のidと、セレクタの中身(例: tag=goblin / type=minecraft:cow)
# @within function test:research/scan/match_entity

$execute if entity @s[$(sel)] run data modify storage test: research_work.found set value "$(id)"
