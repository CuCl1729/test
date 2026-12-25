#> test:research/grant/one
# @input
#   macro {path, id}
#       解放の記録先とid(例: magic.known / fire、unlock.crop / earth_crop)
# @within function test:research/grant/loop

$data modify storage oh_my_dat: _[-4][-4][-4][-4][-4][-4][-4][-4].test.$(path).$(id) set value 1b
