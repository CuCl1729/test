#> test:smith/fuse/pay
# @input
#   macro {fuse_xp_levels}
# クリエイティブなら払わない(材料は置いたまま残る)
# @within function test:smith/fuse
execute if entity @a[tag=station_user,limit=1,gamemode=creative] run return 0
$xp add @a[tag=station_user,limit=1] -$(fuse_xp_levels) levels
