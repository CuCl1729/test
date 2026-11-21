#> test:research/scan/match_block_one
# @input
#   macro {id, block}
#       観測のidとブロックのid
# @within function test:research/scan/match_block

$execute if block ~ ~ ~ $(block) run data modify storage test: research_work.found set value "$(id)"
