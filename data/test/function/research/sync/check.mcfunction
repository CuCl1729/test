#> test:research/sync/check
# @input
#   macro {path, id}
#       解放の記録先とid
# @within function test:research/sync/check_loop

$execute unless data storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.$(path).$(id) run scoreboard players set #rs_all test.temporary 0
