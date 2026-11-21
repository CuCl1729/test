#> test:smith/fuse_main
# 2本目のものを1本目に合わせる。同じ種類なら値の高い方、違う種類なら両方持つ(違う種類は extra の一覧に置く)
# @input
#   macro {key, extra}
#       base_status / status_bonus, extra: base_extra / bonus_extra
# @within function test:smith/fuse
$data modify storage test: smith.mk set value {key:"$(key)",extra:"$(extra)"}
data modify storage test: smith.mq set value []
$execute if data storage test: smith.bd.$(key) run data modify storage test: smith.mq append from storage test: smith.bd.$(key)
function test:smith/fuse_main_loop
$execute if data storage test: smith.bd.$(extra)[0] run data modify storage test: smith.mq set from storage test: smith.bd.$(extra)
function test:smith/fuse_main_loop
