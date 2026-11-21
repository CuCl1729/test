#> test:action/weapon/use_more
# weapon_use.q の先頭の技を、test:action/weapon/use で使う(use は weapon_use.entry があればその技に差し替える)
# @within
#   function test:action/weapon/use_all
#   function test:action/weapon/use_more
execute unless data storage test: weapon_use.q[0] run return 0
data modify storage test: weapon_use.entry set from storage test: weapon_use.q[0]
data remove storage test: weapon_use.q[0]
function test:action/weapon/use
data remove storage test: weapon_use.entry
function test:action/weapon/use_more
