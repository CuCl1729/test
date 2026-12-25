#> test:enchant/lore/loop
# @within
#   function test:enchant/lore
#   function test:enchant/lore/loop
execute unless data storage test: ench_work.lore_list[0] run return 0
function test:enchant/lore/line with storage test: ench_work.lore_list[0]
data remove storage test: ench_work.lore_list[0]
function test:enchant/lore/loop
