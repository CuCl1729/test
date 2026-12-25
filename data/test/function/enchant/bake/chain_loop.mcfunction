#> test:enchant/bake/chain_loop
# ench_work.chain_in の先頭の段(chain[].stage)に効果を焼き込み、ench_work.chain_out に積む
# @within
#   function test:enchant/bake/chain_loop
#   function test:enchant/craft/apply_magic
#   function test:enchant/weapon/action
execute unless data storage test: ench_work.chain_in[0] run return 0
data modify storage test: ench_work.link set from storage test: ench_work.chain_in[0]
data remove storage test: ench_work.chain_in[0]
data modify storage test: ench_work.st set from storage test: ench_work.link.stage
function test:enchant/bake/stage
data modify storage test: ench_work.link.stage set from storage test: ench_work.st
data modify storage test: ench_work.chain_out append from storage test: ench_work.link
function test:enchant/bake/chain_loop
