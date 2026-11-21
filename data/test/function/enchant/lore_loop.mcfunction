#> test:enchant/lore_loop
# @within
#   function test:enchant/lore
#   function test:enchant/lore_loop
execute unless data storage test: ench_work.lore_list[0] run return 0
function test:enchant/lore_line with storage test: ench_work.lore_list[0]
data remove storage test: ench_work.lore_list[0]
function test:enchant/lore_loop
