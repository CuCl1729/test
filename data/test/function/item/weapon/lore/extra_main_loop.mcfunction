#> test:item/weapon/lore/extra_main_loop
# @within
#   function test:item/weapon/lore/extra_main
#   function test:item/weapon/lore/extra_main_loop
execute unless data storage test: lore_work.extra_q[0] run return 0
data modify storage test: lore_work.stat set from storage test: lore_work.extra_q[0]
data modify storage test: lore_work.stat.sign set from storage test: lore_work.extra_sign
function test:item/weapon/lore/stat_line with storage test: lore_work.stat
data remove storage test: lore_work.extra_q[0]
function test:item/weapon/lore/extra_main_loop
