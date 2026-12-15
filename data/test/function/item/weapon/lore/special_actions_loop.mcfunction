#> test:item/weapon/lore/special_actions_loop
# @within
#   function test:item/weapon/lore/special_actions
#   function test:item/weapon/lore/special_actions_loop
execute unless data storage test: lore_work.act_q[0] run return 0
function test:item/weapon/lore/line_begin
data modify storage test: lore_work.line append value {text:"\uE072 ",color:"gold"}
data modify storage test: lore_work.line append value {text:"範囲攻撃(右クリック) ",color:"gray"}
data modify storage test: lore_work.n set from storage test: lore_work.act_q[0].angle
function test:item/weapon/lore/num
data modify storage test: lore_work.line append value {text:"°・",color:"gray"}
data modify storage test: lore_work.n set from storage test: lore_work.act_q[0].multiplier
function test:item/weapon/lore/num
data modify storage test: lore_work.line append value {text:"%",color:"aqua"}
data modify storage test: lore_work.line append value {text:"・MP",color:"gray"}
data modify storage test: lore_work.n set from storage test: lore_work.act_q[0].cost
function test:item/weapon/lore/num_mp
function test:item/weapon/lore/commit
data remove storage test: lore_work.act_q[0]
function test:item/weapon/lore/special_actions_loop
