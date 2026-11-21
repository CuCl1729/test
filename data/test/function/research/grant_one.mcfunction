#> test:research/grant_one
# @input
#   macro {path, id}
#       解放の記録先とid(例: magic.known / fire、unlock.crop / earth_crop)
# @within function test:research/grant_loop

$data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.$(path).$(id) set value 1b
