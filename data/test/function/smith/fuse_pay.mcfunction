#> test:smith/fuse_pay
# @input
#   macro {fuse_xp_levels}
# @within function test:smith/fuse
$xp add @a[tag=station_user,limit=1] -$(fuse_xp_levels) levels
